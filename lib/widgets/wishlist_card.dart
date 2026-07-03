import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import 'comic_panel.dart';

class _WishlistItem {
  final String emoji;
  final String label;
  final Color color;
  const _WishlistItem(this.emoji, this.label, this.color);
}

class WishlistCard extends StatelessWidget {
  const WishlistCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final items = [
      _WishlistItem('🎓', l.wishlistSchool, AppTheme.comicYellow),
      _WishlistItem('🏡', l.wishlistHouse, AppTheme.comicBlue),
      _WishlistItem('🚗', l.wishlistCar, AppTheme.comicRed),
      _WishlistItem('🎮', l.wishlistGame, AppTheme.successColor),
    ];

    return ComicPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.wishlistTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: item.color,
                      border: Border.all(color: AppTheme.inkBlack, width: 2),
                    ),
                    child: Text(item.emoji, style: const TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      item.label,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
