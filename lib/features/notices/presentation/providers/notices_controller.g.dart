// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages notice loading, filtering, in-place expansion, optimistic
/// read-state updates, double-tap protection, and kind rollback on failure.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Manages notice loading, filtering, in-place expansion, optimistic
/// read-state updates, double-tap protection, and kind rollback on failure.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesViewState> {
  /// Manages notice loading, filtering, in-place expansion, optimistic
  /// read-state updates, double-tap protection, and kind rollback on failure.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'e2b4a8c1cdba3f15aa9cf35f0034cd46d11cc0ea';

/// Manages notice loading, filtering, in-place expansion, optimistic
/// read-state updates, double-tap protection, and kind rollback on failure.

abstract class _$NoticesController extends $AsyncNotifier<NoticesViewState> {
  FutureOr<NoticesViewState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesViewState>, NoticesViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesViewState>, NoticesViewState>,
              AsyncValue<NoticesViewState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
