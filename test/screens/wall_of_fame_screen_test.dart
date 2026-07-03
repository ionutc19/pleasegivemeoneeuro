import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:plsgiveme1euro/l10n/app_localizations.dart';
import 'package:plsgiveme1euro/l10n/language_provider.dart';
import 'package:plsgiveme1euro/models/wall_of_fame_entry.dart';
import 'package:plsgiveme1euro/screens/wall_of_fame_screen.dart';
import 'package:plsgiveme1euro/services/wall_of_fame_repository.dart';

class _FakeWallOfFameRepository implements WallOfFameRepository {
  final Future<List<WallOfFameEntry>> Function() onFetch;

  _FakeWallOfFameRepository(this.onFetch);

  @override
  Future<List<WallOfFameEntry>> fetchEntries() => onFetch();

  @override
  Future<bool> nameExists(String username) async => false;

  @override
  Future<void> claim({
    required String username,
    required String productId,
    String? purchaseToken,
  }) async {}
}

Widget _wrap(Widget child) {
  return ChangeNotifierProvider.value(
    value: LanguageProvider(),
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
  testWidgets('shows loading then loaded entries', (tester) async {
    final completer = Completer<List<WallOfFameEntry>>();
    await tester.pumpWidget(
      _wrap(
        WallOfFameScreen(
          repository: _FakeWallOfFameRepository(() => completer.future),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete([
      WallOfFameEntry(
        username: 'Ionut',
        claimedAt: DateTime(2026, 1, 1),
        productId: 'wall_of_fame_lifetime_2_euro',
      ),
    ]);
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Ionut'), findsOneWidget);
  });

  testWidgets('shows empty state when no entries', (tester) async {
    await tester.pumpWidget(
      _wrap(
        WallOfFameScreen(
          repository: _FakeWallOfFameRepository(() async => []),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No names yet. Be the first!'), findsOneWidget);
  });

  testWidgets('shows error state with retry, retry succeeds', (tester) async {
    var shouldThrow = true;
    await tester.pumpWidget(
      _wrap(
        WallOfFameScreen(
          repository: _FakeWallOfFameRepository(() async {
            if (shouldThrow) throw Exception('network down');
            return [
              WallOfFameEntry(
                username: 'Recovered',
                claimedAt: DateTime(2026, 1, 1),
                productId: 'wall_of_fame_lifetime_2_euro',
              ),
            ];
          }),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not load the Wall of Fame.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    shouldThrow = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Recovered'), findsOneWidget);
  });
}
