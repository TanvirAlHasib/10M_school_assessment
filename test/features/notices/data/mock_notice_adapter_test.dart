import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/mock_behavior_controller.dart';
import 'package:notice_101/features/notices/data/datasources/local_read_state_storage.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestBehaviorReader implements MockBehaviorReader {
  bool failNextLoad = false;
  bool failNextSave = false;

  @override
  bool simulateEmptyList = false;

  @override
  Duration responseDelay = Duration.zero;

  @override
  bool consumeFailNextLoad() {
    if (!failNextLoad) return false;
    failNextLoad = false;
    return true;
  }

  @override
  bool consumeFailNextSave() {
    if (!failNextSave) return false;
    failNextSave = false;
    return true;
  }
}

void main() {
  late String fixtureJson;

  setUpAll(() {
    fixtureJson = File('assets/mock/notices.json').readAsStringSync();
  });

  Future<
    ({
      NoticeRepositoryImpl repository,
      _TestBehaviorReader behavior,
      LocalReadStateStorage storage,
    })
  >
  createHarness() async {
    final prefs = await SharedPreferences.getInstance();
    final storage = LocalReadStateStorage(prefs);
    final behavior = _TestBehaviorReader();
    final adapter = MockNoticeAdapter(
      loadAssetJson: () async => fixtureJson,
      readStateStorage: storage,
      behaviorReader: behavior,
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter;
    final remote = NoticeRemoteDataSource(dio);
    final repository = NoticeRepositoryImpl(
      remoteDataSource: remote,
      readStateStorage: storage,
      mockAdapter: adapter,
    );
    return (repository: repository, behavior: behavior, storage: storage);
  }

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('loads all 12 notices and supports unread filter', () async {
    final harness = await createHarness();
    final decoded = jsonDecode(fixtureJson) as Map<String, dynamic>;
    final expectedTotal = (decoded['notices'] as List).length;
    expect(expectedTotal, 12);

    final all = await harness.repository.fetchNotices();
    final unread = await harness.repository.fetchNotices(unreadOnly: true);

    expect(all.length, 12);
    expect(unread.every((n) => !n.isRead), isTrue);
    expect(unread.length, all.where((n) => !n.isRead).length);
  });

  test('keeps read flags in memory and persists across app restarts', () async {
    final firstSession = await createHarness();
    final initial = await firstSession.repository.fetchNotices();
    final firstUnread = initial.firstWhere((n) => !n.isRead);

    await firstSession.repository.markAsRead(firstUnread.id);

    // Same session GET reflects updated in-memory mock API flag.
    final updated = await firstSession.repository.fetchNotices();
    expect(updated.firstWhere((n) => n.id == firstUnread.id).isRead, isTrue);

    // New session (simulating app restart) preserves persisted read state.
    final secondSession = await createHarness();
    final restarted = await secondSession.repository.fetchNotices();
    expect(restarted.firstWhere((n) => n.id == firstUnread.id).isRead, isTrue);
  });

  test('markAllAsRead updates all unread notices and returns count', () async {
    final harness = await createHarness();
    final initial = await harness.repository.fetchNotices();
    final expectedUnreadCount = initial.where((n) => !n.isRead).length;

    final updatedCount = await harness.repository.markAllAsRead();
    expect(updatedCount, expectedUnreadCount);

    final after = await harness.repository.fetchNotices();
    expect(after.every((n) => n.isRead), isTrue);
  });

  test('failNextLoad and failNextSave fail once and then recover', () async {
    final harness = await createHarness();
    harness.behavior.failNextLoad = true;

    await expectLater(
      harness.repository.fetchNotices(),
      throwsA(isA<NoticeLoadFailure>()),
    );

    // Next call succeeds automatically.
    final notices = await harness.repository.fetchNotices();
    expect(notices, isNotEmpty);

    final unread = notices.firstWhere((n) => !n.isRead);
    harness.behavior.failNextSave = true;

    await expectLater(
      harness.repository.markAsRead(unread.id),
      throwsA(isA<NoticeSaveFailure>()),
    );

    // Next save succeeds automatically.
    await harness.repository.markAsRead(unread.id);
    final refreshed = await harness.repository.fetchNotices();
    expect(refreshed.firstWhere((n) => n.id == unread.id).isRead, isTrue);
  });
}
