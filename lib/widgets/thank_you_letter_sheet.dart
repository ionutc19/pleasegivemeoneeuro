import 'package:flutter/material.dart';
import '../config/theme.dart';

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
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('💌', style: TextStyle(fontSize: 40)),
            const SizedBox(height: 12),
            Text(
              'Thank you!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryColor,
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
                child: const Text('That means a lot!'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
