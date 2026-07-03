import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_locale.dart';
import '../l10n/thank_you_letters.dart';

class ThankYouLetterService {
  static String _usedIndicesKey(String languageCode) =>
      'used_letter_indices_$languageCode';

  Future<String> nextLetter(String displayName, String languageCode) async {
    final templates =
        thankYouLettersByLocale[languageCode] ?? thankYouLettersByLocale[AppLocale.fallback]!;

    final prefs = await SharedPreferences.getInstance();
    final key = _usedIndicesKey(languageCode);
    final raw = prefs.getString(key);
    List<int> used;
    try {
      used = raw == null
          ? <int>[]
          : (jsonDecode(raw) as List<dynamic>).map((e) => e as int).toList();
    } catch (_) {
      used = <int>[];
    }

    if (used.length >= templates.length) {
      used = <int>[];
    }

    final available = List<int>.generate(templates.length, (i) => i)
        .where((i) => !used.contains(i))
        .toList();
    final index = available[Random().nextInt(available.length)];

    used.add(index);
    await prefs.setString(key, jsonEncode(used));

    final defaultName =
        defaultNameByLocale[languageCode] ?? defaultNameByLocale[AppLocale.fallback]!;
    final name = displayName.trim().isEmpty ? defaultName : displayName.trim();
    return templates[index].replaceAll('{name}', name);
  }
}
