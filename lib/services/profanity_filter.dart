class ProfanityFilter {
  ProfanityFilter._();

  static const Set<String> _blocked = {
    'fuck',
    'shit',
    'bitch',
    'asshole',
    'bastard',
    'cunt',
    'dick',
    'piss',
    'slut',
    'whore',
    'nigger',
    'faggot',
    'retard',
    'rape',
    'nazi',
  };

  static bool isClean(String username) {
    final normalized = username
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]'), '');
    for (final word in _blocked) {
      if (normalized.contains(word)) return false;
    }
    return true;
  }
}
