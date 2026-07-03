import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import 'comic_button.dart';
import 'comic_panel.dart';
import 'pixel_tag.dart';

class WallOfFameCtaCard extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final bool busy;
  final bool alreadyOwned;
  final VoidCallback onSubmit;
  final VoidCallback onOpenWallOfFame;

  const WallOfFameCtaCard({
    super.key,
    required this.controller,
    required this.errorText,
    required this.busy,
    required this.alreadyOwned,
    required this.onSubmit,
    required this.onOpenWallOfFame,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ComicPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  l.wallOfFameCtaTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(width: 8),
              const PixelTag(text: '2€', color: AppTheme.comicYellow),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l.wallOfFameCtaSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.inkBlack.withValues(alpha: 0.6),
                ),
          ),
          const SizedBox(height: 16),
          if (alreadyOwned) ...[
            Row(
              children: [
                const Icon(Icons.star_rounded, color: AppTheme.comicYellow, size: 28),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.alreadyOnWallOfFame,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          ] else ...[
            TextField(
              controller: controller,
              maxLength: 20,
              decoration: InputDecoration(
                hintText: l.nameHint,
                errorText: errorText,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ComicButton(
                label: l.claimYourSpot,
                icon: Icons.emoji_events_rounded,
                loading: busy,
                onPressed: onSubmit,
                color: AppTheme.comicBlue,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: onOpenWallOfFame,
              child: Text(l.seeWallOfFame),
            ),
          ),
        ],
      ),
    );
  }
}
