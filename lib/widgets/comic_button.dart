import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';

/// A bold, ink-bordered button with a hard offset shadow that flattens
/// when pressed, giving a tactile comic-book "click" feel.
class ComicButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final bool loading;
  final VoidCallback? onPressed;
  final Color color;
  final Color textColor;

  const ComicButton({
    super.key,
    required this.label,
    this.icon,
    this.loading = false,
    required this.onPressed,
    this.color = AppTheme.comicRed,
    this.textColor = Colors.white,
  });

  @override
  State<ComicButton> createState() => _ComicButtonState();
}

class _ComicButtonState extends State<ComicButton> {
  static const double _shadowOffset = 5.0;

  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;

  void _setPressed(bool value) {
    if (_enabled) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _enabled ? 1 : 0.5,
      child: GestureDetector(
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: widget.onPressed,
        child: Padding(
          padding: const EdgeInsets.only(right: _shadowOffset, bottom: _shadowOffset),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            transform: _pressed
                ? Matrix4.translationValues(_shadowOffset, _shadowOffset, 0)
                : Matrix4.identity(),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.inkBlack, width: 3),
              boxShadow: _pressed
                  ? const []
                  : const [
                      BoxShadow(
                        color: AppTheme.inkBlack,
                        offset: Offset(_shadowOffset, _shadowOffset),
                      ),
                    ],
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: widget.loading
                    ? [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: widget.textColor,
                          ),
                        ),
                      ]
                    : [
                        if (widget.icon != null) ...[
                          Icon(widget.icon, color: widget.textColor),
                          const SizedBox(width: 10),
                        ],
                        Text(
                          widget.label.toUpperCase(),
                          style: GoogleFonts.bangers(
                            fontSize: 20,
                            letterSpacing: 1,
                            color: widget.textColor,
                          ),
                        ),
                      ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
