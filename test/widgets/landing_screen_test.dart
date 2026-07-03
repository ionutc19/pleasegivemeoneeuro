import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:plsgiveme1euro/l10n/app_localizations.dart';
import 'package:plsgiveme1euro/l10n/language_provider.dart';
import 'package:plsgiveme1euro/screens/landing_screen.dart';
import 'package:plsgiveme1euro/services/billing_service.dart';

Widget _wrap(Widget child) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: BillingService()),
      ChangeNotifierProvider.value(value: LanguageProvider()),
    ],
    child: MaterialApp(
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    ),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders exact title and CTA copy', (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_wrap(LandingScreen()));
    await tester.pump();

    expect(find.text('Please, give me 1 euro'), findsOneWidget);
    expect(
      find.text("You'll get a motivational, emotional, funny thank you letter."),
      findsOneWidget,
    );
    expect(find.text('SEND 1 EURO'), findsOneWidget);
    expect(
      find.text('Do you want your name on the Wall of Fame?'),
      findsOneWidget,
    );
  });

  testWidgets('renders exact wishlist items', (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_wrap(LandingScreen()));
    await tester.pump();

    expect(find.text('Keep my kids to a good school'), findsOneWidget);
    expect(find.text('Own a small house'), findsOneWidget);
    expect(find.text('Buy an EV car'), findsOneWidget);
    expect(find.text('GTA VI'), findsOneWidget);
  });

  testWidgets('shows language dropdown with current locale flag+code',
      (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_wrap(LandingScreen()));
    await tester.pump();

    expect(find.text('EN'), findsOneWidget);
  });
}
