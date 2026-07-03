import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:plsgiveme1euro/services/thank_you_letter_service.dart';

void main() {
  late ThankYouLetterService service;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service = ThankYouLetterService();
  });

  test('returns a letter containing the display name', () async {
    final letter = await service.nextLetter('Ionut', 'en');
    expect(letter, contains('Ionut'));
  });

  test('falls back to localized default name when name is blank', () async {
    final letter = await service.nextLetter('   ', 'en');
    expect(letter, contains('friend'));

    final roLetter = await service.nextLetter('   ', 'ro');
    expect(roLetter, contains('prieten'));
  });

  test('25 calls return 25 distinct templates, 26th repeats', () async {
    final seen = <String>{};
    for (var i = 0; i < 25; i++) {
      seen.add(await service.nextLetter('friend', 'en'));
    }
    expect(seen.length, 25);

    final again = await service.nextLetter('friend', 'en');
    expect(seen.contains(again), isTrue);
  });

  test('unsupported language code falls back to English templates', () async {
    final letter = await service.nextLetter('Ionut', 'xx');
    expect(letter, contains('Ionut'));
  });
}
