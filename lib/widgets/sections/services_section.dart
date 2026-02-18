import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgLight,
      sectionKey: 'Services',
      child: Column(
        children: [
          Text(
            'See And Know The Best\nServices We Provide',
            style: (isMobile ? AppTheme.h2 : AppTheme.h1)(AppColors.textDark),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'End-to-end mobile development services tailored to your business needs.',
            style: AppTheme.body(AppColors.textDarkSec),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50),
          _buildGrid(isDesktop),
        ],
      ),
    );
  }

  Widget _buildGrid(bool isDesktop) {
    final cards = AppConstants.services.map((s) => _ServiceCard(
          icon: s['icon'] as IconData,
          title: s['title'] as String,
          category: s['category'] as String,
          description: s['desc'] as String,
        ));

    if (isDesktop) {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: cards
            .map((card) => SizedBox(width: 570, child: card))
            .toList(),
      );
    }

    return Column(
      children: cards
          .map((card) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: card,
              ))
          .toList(),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String category;
  final String description;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.category,
    required this.description,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.bgDark : AppColors.bgMuted,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withValues(alpha: 0.3)
                : Colors.transparent,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _hovered
                    ? AppColors.accent.withValues(alpha: 0.15)
                    : AppColors.bgLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                widget.icon,
                color: _hovered ? AppColors.accent : AppColors.textDark,
                size: 24,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.category,
                    style: AppTheme.label(
                      _hovered ? AppColors.accent : AppColors.textDarkSec,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.title,
                    style: AppTheme.h3(
                      _hovered ? AppColors.textWhite : AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    style: AppTheme.bodySmall(
                      _hovered ? AppColors.textGray : AppColors.textDarkSec,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
