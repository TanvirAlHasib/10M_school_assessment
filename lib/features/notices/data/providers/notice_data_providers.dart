import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/debug/mock_behavior_controller.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/features/notices/data/datasources/local_read_state_storage.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/domain/repositories/read_state_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_data_providers.g.dart';

/// Provides [ReadStateStorage] backed by [SharedPreferences].
@Riverpod(keepAlive: true)
ReadStateStorage readStateStorage(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalReadStateStorage(prefs);
}

/// Provides the in-memory + asset-backed [MockNoticeAdapter] for Dio.
@Riverpod(keepAlive: true)
MockNoticeAdapter mockNoticeAdapter(Ref ref) {
  final storage = ref.watch(readStateStorageProvider);
  final behaviorReader = ref.watch(mockBehaviorControllerProvider.notifier);
  return MockNoticeAdapter(
    loadAssetJson: () => rootBundle.loadString('assets/mock/notices.json'),
    readStateStorage: storage,
    behaviorReader: behaviorReader,
  );
}

/// Provides the configured [Dio] instance wired to [MockNoticeAdapter].
@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final adapter = ref.watch(mockNoticeAdapterProvider);
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
  dio.httpClientAdapter = adapter;
  return dio;
}

/// Provides [NoticeRemoteDataSource].
@Riverpod(keepAlive: true)
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSource(ref.watch(noticeDioProvider));
}

/// Provides the concrete [NoticeRepositoryImpl] wired in the composition root.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
    readStateStorage: ref.watch(readStateStorageProvider),
    mockAdapter: ref.watch(mockNoticeAdapterProvider),
  );
}
