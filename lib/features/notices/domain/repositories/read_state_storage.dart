/// Persists local notice read-state overrides across app restarts.
abstract interface class ReadStateStorage {
  /// Returns a map of `noticeId -> isRead` persisted locally.
  Map<String, bool> loadReadOverrides();

  /// Persists the read state for a single notice [id].
  Future<void> saveReadState(String id, bool isRead);

  /// Persists read states for multiple notices in one batch.
  Future<void> saveAllReadStates(Map<String, bool> states);

  /// Clears all locally persisted read overrides.
  Future<void> clearAll();
}
