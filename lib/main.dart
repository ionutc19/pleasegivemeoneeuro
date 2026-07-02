import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'config/theme.dart';
import 'screens/landing_screen.dart';
import 'services/billing_service.dart';
import 'services/user_identity.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserIdentity().load();
  // Not awaited: billing setup must never block the first frame. The UI
  // reacts to BillingService via ChangeNotifier once it catches up.
  BillingService().initialize();

  runApp(const PlsGiveMe1EuroApp());
}

class PlsGiveMe1EuroApp extends StatelessWidget {
  const PlsGiveMe1EuroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: BillingService(),
      child: MaterialApp(
        title: AppConfig.appName,
        theme: AppTheme.light,
        debugShowCheckedModeBanner: false,
        home: LandingScreen(),
      ),
    );
  }
}
