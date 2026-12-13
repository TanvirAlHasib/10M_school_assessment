import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/domain/repositories/read_state_storage.dart';

/// Coordinates remote notice API calls with local read-state persistence.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required this._remoteDataSource,
    required this._readStateStorage,
    required this._mockAdapter,
  });

  final NoticeRemoteDataSource _remoteDataSource;
  final ReadStateStorage _readStateStorage;
  final MockNoticeAdapter _mockAdapter;
  List<String> _knownNoticeIds = const [];

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _remoteDataSource.fetchNotices(
        unreadOnly: unreadOnly,
      );
      final localOverrides = _readStateStorage.loadReadOverrides();
      final notices = response.notices.map((dto) {
        final domain = dto.toDomain();
        final override = localOverrides[domain.id];
        return override == null ? domain : domain.copyWith(isRead: override);
      }).toList();
      if (!unreadOnly) {
        _knownNoticeIds = notices.map((notice) => notice.id).toList();
      }
      return notices;
    } on DioException {
      throw const NoticeLoadFailure();
    } on FormatException {
      throw const NoticeLoadFailure();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _remoteDataSource.markAsRead(id);
      await _readStateStorage.saveReadState(id, true);
    } on DioException {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _remoteDataSource.markAsUnread(id);
      await _readStateStorage.saveReadState(id, false);
    } on DioException {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final updatedCount = await _remoteDataSource.markAllAsRead();
      if (_knownNoticeIds.isNotEmpty) {
        final allReadMap = {for (final id in _knownNoticeIds) id: true};
        await _readStateStorage.saveAllReadStates(allReadMap);
      }
      return updatedCount;
    } on DioException {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<void> resetReadState() async {
    await _readStateStorage.clearAll();
    _mockAdapter.resetInMemoryState();
  }
}
