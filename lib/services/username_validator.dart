import 'profanity_filter.dart';

class UsernameValidator {
  UsernameValidator._();

  static final RegExp _allowedChars = RegExp(r'^[a-zA-Z0-9_\- ]+$');

  /// Returns a user-friendly error message, or null if [raw] is valid.
  static String? validate(String raw) {
    final trimmed = raw.trim();

    if (trimmed.isEmpty) {
      return 'Please enter a name.';
    }
    if (trimmed.length < 3) {
      return 'Name must be at least 3 characters.';
    }
    if (trimmed.length > 20) {
      return 'Name must be 20 characters or fewer.';
    }
    if (!_allowedChars.hasMatch(trimmed)) {
      return 'Only letters, numbers, spaces, _ and - are allowed.';
    }
    if (!ProfanityFilter.isClean(trimmed)) {
      return 'That name isn\'t allowed. Please choose another.';
    }
    return null;
  }
}
