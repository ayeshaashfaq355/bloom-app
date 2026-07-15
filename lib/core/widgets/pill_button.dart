import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum PillButtonStyle { primary, secondary, text }

/// Section 1.3 — Primary / Secondary / Tertiary button system.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.style = PillButtonStyle.primary,
    this.icon,
  });

  final String label;
  final VoidCallback? onTap;
  final PillButtonStyle style;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 8)],
        Text(label),
      ],
    );

    switch (style) {
      case PillButtonStyle.primary:
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(onPressed: onTap, child: child),
        );
      case PillButtonStyle.secondary:
        return SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: isDark ? AppColors.nightLavender : AppColors.lavender, width: 1.5),
              foregroundColor: theme.colorScheme.onSurface,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
              textStyle: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
            ),
            child: child,
          ),
        );
      case PillButtonStyle.text:
        return TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(foregroundColor: theme.colorScheme.onSurface),
          child: child,
        );
    }
  }
}
