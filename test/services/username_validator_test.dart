import 'package:flutter_test/flutter_test.dart';
import 'package:plsgiveme1euro/services/username_validator.dart';

void main() {
  group('UsernameValidator', () {
    test('rejects empty', () {
      expect(UsernameValidator.validate(''), isNotNull);
      expect(UsernameValidator.validate('   '), isNotNull);
    });

    test('rejects too short', () {
      expect(UsernameValidator.validate('ab'), isNotNull);
    });

    test('rejects too long', () {
      expect(UsernameValidator.validate('a' * 21), isNotNull);
    });

    test('rejects invalid characters', () {
      expect(UsernameValidator.validate('bad@name!'), isNotNull);
    });

    test('rejects profanity', () {
      expect(UsernameValidator.validate('shit head'), isNotNull);
    });

    test('trims whitespace before validating', () {
      expect(UsernameValidator.validate('   ab   '), isNotNull);
      expect(UsernameValidator.validate('  Ionut  '), isNull);
    });

    test('accepts valid names', () {
      expect(UsernameValidator.validate('Ionut'), isNull);
      expect(UsernameValidator.validate('ion_ut-19'), isNull);
      expect(UsernameValidator.validate('cool guy'), isNull);
      expect(UsernameValidator.validate('abc'), isNull);
      expect(UsernameValidator.validate('a' * 20), isNull);
    });
  });
}
