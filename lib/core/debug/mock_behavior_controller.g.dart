// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_behavior_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Deterministic debug switchboard for demonstrating Error, Empty, and Rollback
/// states without random failures.

@ProviderFor(MockBehaviorController)
final mockBehaviorControllerProvider = MockBehaviorControllerProvider._();

/// Deterministic debug switchboard for demonstrating Error, Empty, and Rollback
/// states without random failures.
final class MockBehaviorControllerProvider
    extends $NotifierProvider<MockBehaviorController, MockBehaviorState> {
  /// Deterministic debug switchboard for demonstrating Error, Empty, and Rollback
  /// states without random failures.
  MockBehaviorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockBehaviorControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockBehaviorControllerHash();

  @$internal
  @override
  MockBehaviorController create() => MockBehaviorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockBehaviorState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockBehaviorState>(value),
    );
  }
}

String _$mockBehaviorControllerHash() =>
    r'b4733327893c66524b029216012b2135d44a027d';

/// Deterministic debug switchboard for demonstrating Error, Empty, and Rollback
/// states without random failures.

abstract class _$MockBehaviorController extends $Notifier<MockBehaviorState> {
  MockBehaviorState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MockBehaviorState, MockBehaviorState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MockBehaviorState, MockBehaviorState>,
              MockBehaviorState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
