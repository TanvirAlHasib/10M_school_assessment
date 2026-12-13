import 'dart:convert';

import 'package:notice_101/features/notices/domain/repositories/read_state_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [ReadStateStorage] implementation backed by [SharedPreferences].
class LocalReadStateStorage implements ReadStateStorage {
  LocalReadStateStorage(this._prefs);

  static const _storageKey = 'notice_101_read_overrides';
  final SharedPreferences _prefs;

  @override
  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const {};
      return decoded.map(
        (key, value) => MapEntry(key, value is bool ? value : false),
      );
    } on FormatException {
      return const {};
    }
  }

  @override
  Future<void> saveReadState(String id, bool isRead) async {
    final updated = Map<String, bool>.from(loadReadOverrides())..[id] = isRead;
    await _persist(updated);
  }

  @override
  Future<void> saveAllReadStates(Map<String, bool> states) async {
    final updated = Map<String, bool>.from(loadReadOverrides())..addAll(states);
    await _persist(updated);
  }

  @override
  Future<void> clearAll() async {
    await _prefs.remove(_storageKey);
  }

  Future<void> _persist(Map<String, bool> states) async {
    await _prefs.setString(_storageKey, jsonEncode(states));
  }
}
