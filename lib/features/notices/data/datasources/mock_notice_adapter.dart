import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:notice_101/core/debug/mock_behavior_controller.dart';
import 'package:notice_101/features/notices/domain/repositories/read_state_storage.dart';

typedef AssetJsonLoader = Future<String> Function();

/// In-process Dio [HttpClientAdapter] simulating the Notice 101 REST endpoints.
///
/// Keeps read flags in memory across requests during the session and seeds
/// initial flags from [ReadStateStorage] so restarts preserve read state.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this._loadAssetJson,
    required this._readStateStorage,
    required this._behaviorReader,
  });

  final AssetJsonLoader _loadAssetJson;
  final ReadStateStorage _readStateStorage;
  final MockBehaviorReader _behaviorReader;

  List<Map<String, dynamic>>? _inMemoryNotices;

  /// Clears the cached in-memory notices so the next request reloads the
  /// starter asset JSON.
  void resetInMemoryState() {
    _inMemoryNotices = null;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final delay = _behaviorReader.responseDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final notices = await _ensureSeeded();
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options, notices);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      return _handleReadAll(notices);
    }

    if (method == 'POST' && path.startsWith('/notices/')) {
      final segments = path.split('/').where((s) => s.isNotEmpty).toList();
      if (segments.length == 3 &&
          segments[0] == 'notices' &&
          (segments[2] == 'read' || segments[2] == 'unread')) {
        final id = segments[1];
        final markRead = segments[2] == 'read';
        return _handleSingleToggle(notices, id: id, isRead: markRead);
      }
    }

    return _jsonResponse(
      statusCode: 404,
      body: {'error': 'Not found: $method $path'},
    );
  }

  Future<List<Map<String, dynamic>>> _ensureSeeded() async {
    if (_inMemoryNotices != null) return _inMemoryNotices!;

    final rawJson = await _loadAssetJson();
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
    final persistedOverrides = _readStateStorage.loadReadOverrides();

    _inMemoryNotices = rawList.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (persistedOverrides.containsKey(id)) {
        copy['is_read'] = persistedOverrides[id];
      }
      return copy;
    }).toList();

    return _inMemoryNotices!;
  }

  ResponseBody _handleGetNotices(
    RequestOptions options,
    List<Map<String, dynamic>> notices,
  ) {
    if (_behaviorReader.consumeFailNextLoad()) {
      return _jsonResponse(
        statusCode: 503,
        body: {'error': 'Simulated network outage'},
      );
    }

    if (_behaviorReader.simulateEmptyList) {
      return _jsonResponse(
        statusCode: 200,
        body: {
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        },
      );
    }

    final unreadOnly = options.queryParameters['filter'] == 'unread';
    final filtered = unreadOnly
        ? notices
              .where((item) => item['is_read'] == false)
              .map((item) => Map<String, dynamic>.from(item))
              .toList()
        : notices.map((item) => Map<String, dynamic>.from(item)).toList();

    return _jsonResponse(
      statusCode: 200,
      body: {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': filtered,
      },
    );
  }

  ResponseBody _handleSingleToggle(
    List<Map<String, dynamic>> notices, {
    required String id,
    required bool isRead,
  }) {
    if (_behaviorReader.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 503,
        body: {'error': 'Simulated save failure'},
      );
    }

    final index = notices.indexWhere((item) => item['id'] == id);
    if (index == -1) {
      return _jsonResponse(
        statusCode: 404,
        body: {'error': 'Notice not found'},
      );
    }

    notices[index]['is_read'] = isRead;
    return _jsonResponse(statusCode: 200, body: {'id': id, 'is_read': isRead});
  }

  ResponseBody _handleReadAll(List<Map<String, dynamic>> notices) {
    if (_behaviorReader.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 503,
        body: {'error': 'Simulated batch save failure'},
      );
    }

    var updatedCount = 0;
    for (final notice in notices) {
      if (notice['is_read'] != true) {
        notice['is_read'] = true;
        updatedCount++;
      }
    }

    return _jsonResponse(statusCode: 200, body: {'updated': updatedCount});
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {
    _inMemoryNotices = null;
  }
}
