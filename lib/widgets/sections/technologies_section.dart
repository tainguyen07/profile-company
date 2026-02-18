import 'dart:math';
import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class TechnologiesSection extends StatelessWidget {
  const TechnologiesSection({super.key});

  static const _techIcons = {
    'Swift': Icons.apple,
    'Flutter': Icons.flutter_dash,
    'Firebase': Icons.local_fire_department,
    'ARKit': Icons.view_in_ar,
    'CoreML': Icons.psychology,
    'REST APIs': Icons.api,
  };

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgDark,
      child: Column(
        children: [
          Text(
            'Integrated With Your\nFavorite Tools',
            style: (isMobile ? AppTheme.h2 : AppTheme.h1)(AppColors.textWhite),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'We work with the technologies you already know and love.',
            style: AppTheme.body(AppColors.textGray),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 60),
          _buildDiagram(isMobile),
        ],
      ),
    );
  }

  Widget _buildDiagram(bool isMobile) {
    final size = isMobile ? 300.0 : 440.0;
    final radius = isMobile ? 120.0 : 180.0;
    final center = size / 2;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ConnectionPainter(
          center: Offset(center, center),
          radius: radius,
          nodeCount: AppConstants.technologies.length,
        ),
        child: Stack(
          children: [
            // Center logo
            Positioned(
              left: center - 36,
              top: center - 36,
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'SL',
                    style: AppTheme.h3(AppColors.textDark),
                  ),
                ),
              ),
            ),
            // Tech nodes
            ...List.generate(AppConstants.technologies.length, (i) {
              final angle = (2 * pi * i / AppConstants.technologies.length) - pi / 2;
              final x = center + radius * cos(angle) - 36;
              final y = center + radius * sin(angle) - 30;
              final tech = AppConstants.technologies[i];

              return Positioned(
                left: x,
                top: y,
                child: _TechNodeWidget(
                  label: tech,
                  icon: _techIcons[tech] ?? Icons.code,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _TechNodeWidget extends StatefulWidget {
  final String label;
  final IconData icon;

  const _TechNodeWidget({required this.label, required this.icon});

  @override
  State<_TechNodeWidget> createState() => _TechNodeWidgetState();
}

class _TechNodeWidgetState extends State<_TechNodeWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 72,
        padding: const EdgeInsets.symmetric(vertical: 10),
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
              size: 22,
            ),
            const SizedBox(height: 6),
            Text(
              widget.label,
              style: AppTheme.label(
                _hovered ? AppColors.accent : AppColors.textGray,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ConnectionPainter extends CustomPainter {
  final Offset center;
  final double radius;
  final int nodeCount;

  _ConnectionPainter({
    required this.center,
    required this.radius,
    required this.nodeCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.15)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < nodeCount; i++) {
      final angle = (2 * pi * i / nodeCount) - pi / 2;
      final nodeCenter = Offset(
        center.dx + radius * cos(angle),
        center.dy + radius * sin(angle),
      );
      canvas.drawLine(center, nodeCenter, paint);
    }

    // Draw subtle ring
    final ringPaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.06)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, ringPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
