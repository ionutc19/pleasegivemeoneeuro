import 'package:flutter/material.dart';
import 'cute_button.dart';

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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Do you want your name on the Wall of Fame?',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'A lifetime spot, forever, for 2 euro.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            const SizedBox(height: 16),
            if (alreadyOwned) ...[
              Row(
                children: [
                  const Icon(Icons.star_rounded, color: Colors.amber),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text("You're already on the Wall of Fame!"),
                  ),
                ],
              ),
            ] else ...[
              TextField(
                controller: controller,
                maxLength: 20,
                decoration: InputDecoration(
                  hintText: 'Your name',
                  errorText: errorText,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: CuteButton(
                  label: 'Claim your spot (2€)',
                  icon: Icons.emoji_events_rounded,
                  loading: busy,
                  onPressed: onSubmit,
                  gradientColors: const [
                    Color(0xFF6EC6FF),
                    Color(0xFF5B9DF9),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: onOpenWallOfFame,
                child: const Text('See the Wall of Fame'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
