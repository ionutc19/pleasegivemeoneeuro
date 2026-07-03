import 'package:flutter_test/flutter_test.dart';
import 'package:plsgiveme1euro/services/username_validator.dart';

void main() {
  group('UsernameValidator', () {
    test('rejects empty', () {
      expect(UsernameValidator.validate(''), UsernameError.required);
      expect(UsernameValidator.validate('   '), UsernameError.required);
    });

    test('rejects too short', () {
      expect(UsernameValidator.validate('ab'), UsernameError.tooShort);
    });

    test('rejects too long', () {
      expect(UsernameValidator.validate('a' * 21), UsernameError.tooLong);
    });

    test('rejects invalid characters', () {
      expect(UsernameValidator.validate('bad@name!'), UsernameError.invalidChars);
    });

    test('rejects profanity', () {
      expect(UsernameValidator.validate('shit head'), UsernameError.profanity);
    });

    test('trims whitespace before validating', () {
      expect(UsernameValidator.validate('   ab   '), UsernameError.tooShort);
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
