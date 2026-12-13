// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Domain-level Riverpod contract for [NoticeRepository].
///
/// Overridden in the app composition root (`main.dart`) so the presentation
/// layer depends strictly on `domain` and never imports `data`.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// Domain-level Riverpod contract for [NoticeRepository].
///
/// Overridden in the app composition root (`main.dart`) so the presentation
/// layer depends strictly on `domain` and never imports `data`.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Domain-level Riverpod contract for [NoticeRepository].
  ///
  /// Overridden in the app composition root (`main.dart`) so the presentation
  /// layer depends strictly on `domain` and never imports `data`.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'1f1e8cf65c1823d54e10b5e0978d1803043f587c';
