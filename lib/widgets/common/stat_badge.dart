import 'package:flutter/material.dart';
import '../../config/app_theme.dart';

class StatBadge extends StatelessWidget {
  final String value;
  final String label;
  final bool darkMode;

  const StatBadge({
    super.key,
    required this.value,
    required this.label,
    this.darkMode = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.stat(AppColors.accent),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTheme.bodySmall(
            darkMode ? AppColors.textGray : AppColors.textDarkSec,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
