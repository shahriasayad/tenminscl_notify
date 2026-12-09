import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read-state overrides (`noticeId -> isRead`) locally.
abstract interface class NoticeLocalStorage {
  /// Returns saved read-state overrides, or an empty map when none exist.
  Future<Map<String, bool>> loadReadOverrides();

  /// Persists a single notice's read state override.
  Future<void> saveReadOverride(String id, bool isRead);

  /// Persists multiple notice read-state overrides atomically.
  Future<void> saveReadOverrides(Map<String, bool> overrides);
}

/// [SharedPreferences]-backed implementation of [NoticeLocalStorage].
///
/// Only stores `{noticeId: bool}` overrides rather than full notice payloads.
class SharedPreferencesNoticeLocalStorage implements NoticeLocalStorage {
  SharedPreferencesNoticeLocalStorage({
    Future<SharedPreferences> Function()? prefsProvider,
  }) : _prefsProvider = prefsProvider ?? SharedPreferences.getInstance;

  static const String storageKey = 'notice_read_overrides';

  final Future<SharedPreferences> Function() _prefsProvider;

  @override
  Future<Map<String, bool>> loadReadOverrides() async {
    final prefs = await _prefsProvider();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      return {};
    }

    return {
      for (final entry in decoded.entries)
        if (entry.value is bool) entry.key: entry.value as bool,
    };
  }

  @override
  Future<void> saveReadOverride(String id, bool isRead) async {
    final current = await loadReadOverrides();
    current[id] = isRead;
    await saveReadOverrides(current);
  }

  @override
  Future<void> saveReadOverrides(Map<String, bool> overrides) async {
    final prefs = await _prefsProvider();
    final current = await loadReadOverrides();
    current.addAll(overrides);
    await prefs.setString(storageKey, jsonEncode(current));
  }
}
