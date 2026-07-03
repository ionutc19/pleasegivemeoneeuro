import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';

Future<void> showThankYouLetterSheet(BuildContext context, String letter) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => ThankYouLetterSheet(letter: letter),
  );
}

class ThankYouLetterSheet extends StatelessWidget {
  final String letter;

  const ThankYouLetterSheet({super.key, required this.letter});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.inkBlack, width: 4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('💥', style: TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Text(
              l.thankYouHeading,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppTheme.comicRed,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              letter,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.thankYouCta),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
