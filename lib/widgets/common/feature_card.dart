import 'package:flutter/material.dart';
import '../../config/app_theme.dart';

class FeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool darkMode;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.darkMode = true,
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.darkMode ? AppColors.cardDark : AppColors.bgMuted;
    final titleColor = widget.darkMode ? AppColors.textWhite : AppColors.textDark;
    final descColor = widget.darkMode ? AppColors.textGray : AppColors.textDarkSec;
    final borderColor = _hovered ? AppColors.accent.withValues(alpha: 0.3) : AppColors.borderSubtle;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(widget.icon, color: AppColors.accent, size: 24),
            ),
            const SizedBox(height: 20),
            Text(widget.title, style: AppTheme.h3(titleColor)),
            const SizedBox(height: 10),
            Text(widget.description, style: AppTheme.body(descColor)),
          ],
        ),
      ),
    );
  }
}
