import 'profanity_filter.dart';

enum UsernameError { required, tooShort, tooLong, invalidChars, profanity }

class UsernameValidator {
  UsernameValidator._();

  static final RegExp _allowedChars = RegExp(r'^[a-zA-Z0-9_\- ]+$');

  /// Returns the validation error, or null if [raw] is valid.
  static UsernameError? validate(String raw) {
    final trimmed = raw.trim();

    if (trimmed.isEmpty) {
      return UsernameError.required;
    }
    if (trimmed.length < 3) {
      return UsernameError.tooShort;
    }
    if (trimmed.length > 20) {
      return UsernameError.tooLong;
    }
    if (!_allowedChars.hasMatch(trimmed)) {
      return UsernameError.invalidChars;
    }
    if (!ProfanityFilter.isClean(trimmed)) {
      return UsernameError.profanity;
    }
    return null;
  }
}
