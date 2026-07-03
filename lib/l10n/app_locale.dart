class AppLocaleOption {
  final String code;
  final String flag;

  const AppLocaleOption(this.code, this.flag);
}

class AppLocale {
  AppLocale._();

  static const List<AppLocaleOption> supported = [
    AppLocaleOption('en', '🇬🇧'),
    AppLocaleOption('ro', '🇷🇴'),
    AppLocaleOption('zh', '🇨🇳'),
    AppLocaleOption('ru', '🇷🇺'),
    AppLocaleOption('ko', '🇰🇷'),
    AppLocaleOption('ja', '🇯🇵'),
    AppLocaleOption('it', '🇮🇹'),
    AppLocaleOption('fr', '🇫🇷'),
    AppLocaleOption('es', '🇪🇸'),
    AppLocaleOption('de', '🇩🇪'),
    AppLocaleOption('nl', '🇳🇱'),
  ];

  static const String fallback = 'en';

  static AppLocaleOption optionFor(String code) {
    return supported.firstWhere(
      (o) => o.code == code,
      orElse: () => supported.first,
    );
  }
}
