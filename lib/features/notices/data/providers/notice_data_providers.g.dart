// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides [ReadStateStorage] backed by [SharedPreferences].

@ProviderFor(readStateStorage)
final readStateStorageProvider = ReadStateStorageProvider._();

/// Provides [ReadStateStorage] backed by [SharedPreferences].

final class ReadStateStorageProvider
    extends
        $FunctionalProvider<
          ReadStateStorage,
          ReadStateStorage,
          ReadStateStorage
        >
    with $Provider<ReadStateStorage> {
  /// Provides [ReadStateStorage] backed by [SharedPreferences].
  ReadStateStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readStateStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readStateStorageHash();

  @$internal
  @override
  $ProviderElement<ReadStateStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReadStateStorage create(Ref ref) {
    return readStateStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadStateStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadStateStorage>(value),
    );
  }
}

String _$readStateStorageHash() => r'75cec87e8adc62d4a28a4cc979321c5b38a46866';

/// Provides the in-memory + asset-backed [MockNoticeAdapter] for Dio.

@ProviderFor(mockNoticeAdapter)
final mockNoticeAdapterProvider = MockNoticeAdapterProvider._();

/// Provides the in-memory + asset-backed [MockNoticeAdapter] for Dio.

final class MockNoticeAdapterProvider
    extends
        $FunctionalProvider<
          MockNoticeAdapter,
          MockNoticeAdapter,
          MockNoticeAdapter
        >
    with $Provider<MockNoticeAdapter> {
  /// Provides the in-memory + asset-backed [MockNoticeAdapter] for Dio.
  MockNoticeAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticeAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticeAdapterHash();

  @$internal
  @override
  $ProviderElement<MockNoticeAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockNoticeAdapter create(Ref ref) {
    return mockNoticeAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticeAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticeAdapter>(value),
    );
  }
}

String _$mockNoticeAdapterHash() => r'5c7f10764745fbdff54a6907c4f00d6d61b91523';

/// Provides the configured [Dio] instance wired to [MockNoticeAdapter].

@ProviderFor(noticeDio)
final noticeDioProvider = NoticeDioProvider._();

/// Provides the configured [Dio] instance wired to [MockNoticeAdapter].

final class NoticeDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Provides the configured [Dio] instance wired to [MockNoticeAdapter].
  NoticeDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticeDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticeDioHash() => r'4255d5a676468a7cfe2472806fa6b8af63c0fdd4';

/// Provides [NoticeRemoteDataSource].

@ProviderFor(noticeRemoteDataSource)
final noticeRemoteDataSourceProvider = NoticeRemoteDataSourceProvider._();

/// Provides [NoticeRemoteDataSource].

final class NoticeRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeRemoteDataSource,
          NoticeRemoteDataSource,
          NoticeRemoteDataSource
        >
    with $Provider<NoticeRemoteDataSource> {
  /// Provides [NoticeRemoteDataSource].
  NoticeRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeRemoteDataSource create(Ref ref) {
    return noticeRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRemoteDataSource>(value),
    );
  }
}

String _$noticeRemoteDataSourceHash() =>
    r'674955ac9e26ac3cb5c372dd282da1b37910c4dd';

/// Provides the concrete [NoticeRepositoryImpl] wired in the composition root.

@ProviderFor(noticeRepositoryImpl)
final noticeRepositoryImplProvider = NoticeRepositoryImplProvider._();

/// Provides the concrete [NoticeRepositoryImpl] wired in the composition root.

final class NoticeRepositoryImplProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Provides the concrete [NoticeRepositoryImpl] wired in the composition root.
  NoticeRepositoryImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryImplProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryImplHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepositoryImpl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryImplHash() =>
    r'b109876881e0f79f6901322953ff1c49ccf1dc7a';
