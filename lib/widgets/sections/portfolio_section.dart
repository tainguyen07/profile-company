import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgDark,
      sectionKey: 'Portfolio',
      child: Column(
        children: [
          Text(
            'Our Portfolio',
            style: (isMobile ? AppTheme.h2 : AppTheme.h1)(AppColors.textWhite),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Apps that have generated real revenue and reached hundreds of thousands of users.',
            style: AppTheme.body(AppColors.textGray),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50),
          _buildGrid(isDesktop, isMobile),
        ],
      ),
    );
  }

  Widget _buildGrid(bool isDesktop, bool isMobile) {
    final crossAxisCount = isDesktop ? 3 : (isMobile ? 1 : 2);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: isMobile ? 1.6 : 1.2,
      ),
      itemCount: AppConstants.portfolio.length,
      itemBuilder: (context, index) {
        final app = AppConstants.portfolio[index];
        return _PortfolioCard(
          name: app['name'] as String,
          tagline: app['tagline'] as String,
          metrics: app['metrics'] as String,
          tags: (app['tags'] as List).cast<String>(),
        );
      },
    );
  }
}

class _PortfolioCard extends StatefulWidget {
  final String name;
  final String tagline;
  final String metrics;
  final List<String> tags;

  const _PortfolioCard({
    required this.name,
    required this.tagline,
    required this.metrics,
    required this.tags,
  });

  @override
  State<_PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<_PortfolioCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.elevated : AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withValues(alpha: 0.3)
                : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          widget.name[0],
                          style: AppTheme.h3(AppColors.accent),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.name, style: AppTheme.h3(AppColors.textWhite)),
                          Text(widget.tagline,
                              style: AppTheme.bodySmall(AppColors.textGray)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.metrics,
                    style: AppTheme.label(AppColors.accent),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: widget.tags
                      .map((tag) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.borderSubtle,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              tag,
                              style: AppTheme.label(AppColors.textGray),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
