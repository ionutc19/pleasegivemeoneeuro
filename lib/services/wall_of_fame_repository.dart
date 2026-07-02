import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wall_of_fame_entry.dart';

abstract class WallOfFameRepository {
  Future<List<WallOfFameEntry>> fetchEntries();
  Future<bool> nameExists(String username);
  Future<void> claim({
    required String username,
    required String productId,
    String? purchaseToken,
  });
}

/// SharedPreferences-backed default implementation. Swap for a
/// RemoteWallOfFameRepository (GET/POST /api/wall-of-fame) once a
/// backend exists, without changing any calling UI code.
class LocalWallOfFameRepository implements WallOfFameRepository {
  static const String _entriesKey = 'wall_of_fame_entries';

  @override
  Future<List<WallOfFameEntry>> fetchEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_entriesKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => WallOfFameEntry.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.claimedAt.compareTo(a.claimedAt));
  }

  @override
  Future<bool> nameExists(String username) async {
    final entries = await fetchEntries();
    final normalized = username.trim().toLowerCase();
    return entries.any((e) => e.username.toLowerCase() == normalized);
  }

  @override
  Future<void> claim({
    required String username,
    required String productId,
    String? purchaseToken,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = await fetchEntries();
    entries.add(WallOfFameEntry(
      username: username.trim(),
      claimedAt: DateTime.now(),
      productId: productId,
      purchaseToken: purchaseToken,
    ));
    final raw = jsonEncode(entries.map((e) => e.toJson()).toList());
    await prefs.setString(_entriesKey, raw);
  }
}
