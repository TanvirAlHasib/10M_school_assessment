import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mock_behavior_controller.g.dart';

/// Read-only view of mock API behavior flags used by the mock HTTP adapter.
abstract interface class MockBehaviorReader {
  Duration get responseDelay;
  bool get simulateEmptyList;
  bool consumeFailNextLoad();
  bool consumeFailNextSave();
}

/// Immutable state for deterministic mock API failure and empty-state toggles.
class MockBehaviorState {
  const MockBehaviorState({
    this.failNextLoad = false,
    this.failNextSave = false,
    this.simulateEmptyList = false,
    this.responseDelay = const Duration(seconds: 5),
  });

  final bool failNextLoad;
  final bool failNextSave;
  final bool simulateEmptyList;
  final Duration responseDelay;

  MockBehaviorState copyWith({
    bool? failNextLoad,
    bool? failNextSave,
    bool? simulateEmptyList,
    Duration? responseDelay,
  }) {
    return MockBehaviorState(
      failNextLoad: failNextLoad ?? this.failNextLoad,
      failNextSave: failNextSave ?? this.failNextSave,
      simulateEmptyList: simulateEmptyList ?? this.simulateEmptyList,
      responseDelay: responseDelay ?? this.responseDelay,
    );
  }
}

/// Deterministic debug switchboard for demonstrating Error, Empty, and Rollback
/// states without random failures.
@Riverpod(keepAlive: true)
class MockBehaviorController extends _$MockBehaviorController
    implements MockBehaviorReader {
  @override
  MockBehaviorState build() => const MockBehaviorState();

  @override
  Duration get responseDelay => state.responseDelay;

  @override
  bool get simulateEmptyList => state.simulateEmptyList;

  /// Arms or disarms failing the next `GET /notices` call once.
  void setFailNextLoad(bool value) {
    state = state.copyWith(failNextLoad: value);
  }

  /// Arms or disarms failing the next `POST` read/unread/read-all call once.
  void setFailNextSave(bool value) {
    state = state.copyWith(failNextSave: value);
  }

  /// Toggles returning an empty notice list from `GET /notices`.
  void setSimulateEmptyList(bool value) {
    state = state.copyWith(simulateEmptyList: value);
  }

  /// Overrides simulated network latency (used primarily in automated tests).
  void setResponseDelay(Duration delay) {
    state = state.copyWith(responseDelay: delay);
  }

  @override
  bool consumeFailNextLoad() {
    if (!state.failNextLoad) return false;
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  @override
  bool consumeFailNextSave() {
    if (!state.failNextSave) return false;
    state = state.copyWith(failNextSave: false);
    return true;
  }
}
