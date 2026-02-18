import 'package:flutter/material.dart';
import '../../config/app_theme.dart';

class TechNode extends StatefulWidget {
  final String label;
  final IconData icon;

  const TechNode({
    super.key,
    required this.label,
    required this.icon,
  });

  @override
  State<TechNode> createState() => _TechNodeState();
}

class _TechNodeState extends State<TechNode> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.elevated : AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withValues(alpha: 0.4)
                : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              color: _hovered ? AppColors.accent : AppColors.textGray,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              widget.label,
              style: AppTheme.label(
                _hovered ? AppColors.accent : AppColors.textGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
