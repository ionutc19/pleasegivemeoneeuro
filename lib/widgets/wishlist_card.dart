import 'package:flutter/material.dart';
import '../config/theme.dart';

class _WishlistItem {
  final String emoji;
  final String label;
  const _WishlistItem(this.emoji, this.label);
}

class WishlistCard extends StatelessWidget {
  const WishlistCard({super.key});

  static const List<_WishlistItem> _items = [
    _WishlistItem('🎓', 'Keep my kids to a good school'),
    _WishlistItem('🏡', 'Own a small house'),
    _WishlistItem('🚗', 'Buy an EV car'),
    _WishlistItem('🎮', 'GTA VI'),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My little wishlist ✨',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            ..._items.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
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
      ),
    );
  }
}
