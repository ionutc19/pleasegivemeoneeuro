import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../l10n/app_locale.dart';
import '../l10n/language_provider.dart';

class LanguageDropdown extends StatelessWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final current = AppLocale.optionFor(languageProvider.locale.languageCode);

    return PopupMenuButton<String>(
      onSelected: (code) => context.read<LanguageProvider>().setLocale(code),
      itemBuilder: (context) => AppLocale.supported
          .map(
            (option) => PopupMenuItem<String>(
              value: option.code,
              child: Text('${option.flag}  ${option.code.toUpperCase()}'),
            ),
          )
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppTheme.inkBlack, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(current.flag, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 6),
            Text(
              current.code.toUpperCase(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.inkBlack,
              ),
            ),
            const Icon(Icons.arrow_drop_down, color: AppTheme.inkBlack, size: 18),
          ],
        ),
      ),
    );
  }
}
