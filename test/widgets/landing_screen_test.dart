import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:plsgiveme1euro/screens/landing_screen.dart';
import 'package:plsgiveme1euro/services/billing_service.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders exact title and CTA copy', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: BillingService(),
        child: MaterialApp(home: LandingScreen()),
      ),
    );
    await tester.pump();

    expect(find.text('Please, give me 1 euro'), findsOneWidget);
    expect(
      find.text("You'll get a motivational, emotional, funny thank you letter."),
      findsOneWidget,
    );
    expect(find.text('Send 1 euro'), findsOneWidget);
    expect(
      find.text('Do you want your name on the Wall of Fame?'),
      findsOneWidget,
    );
  });

  testWidgets('renders exact wishlist items', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: BillingService(),
        child: MaterialApp(home: LandingScreen()),
      ),
    );
    await tester.pump();

    expect(find.text('Keep my kids to a good school'), findsOneWidget);
    expect(find.text('Own a small house'), findsOneWidget);
    expect(find.text('Buy an EV car'), findsOneWidget);
    expect(find.text('GTA VI'), findsOneWidget);
  });
}
