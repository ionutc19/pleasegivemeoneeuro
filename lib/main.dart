import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'config/theme.dart';
import 'l10n/app_localizations.dart';
import 'l10n/language_provider.dart';
import 'screens/landing_screen.dart';
import 'services/billing_service.dart';
import 'services/user_identity.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserIdentity().load();
  final languageProvider = LanguageProvider();
  await languageProvider.load();
  // Not awaited: billing setup must never block the first frame. The UI
  // reacts to BillingService via ChangeNotifier once it catches up.
  BillingService().initialize();

  runApp(PlsGiveMe1EuroApp(languageProvider: languageProvider));
}

class PlsGiveMe1EuroApp extends StatelessWidget {
  final LanguageProvider languageProvider;

  const PlsGiveMe1EuroApp({super.key, required this.languageProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: BillingService()),
        ChangeNotifierProvider.value(value: languageProvider),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, lang, _) {
          return MaterialApp(
            title: AppConfig.appName,
            theme: AppTheme.light,
            debugShowCheckedModeBanner: false,
            locale: lang.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: LandingScreen(),
          );
        },
      ),
    );
  }
}
