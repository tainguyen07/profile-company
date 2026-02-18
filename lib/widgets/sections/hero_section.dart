import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/feature_card.dart';
import '../common/stat_badge.dart';
import '../common/responsive_builder.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgDark,
      sectionKey: 'Home',
      child: Column(
        children: [
          Text(
            AppConstants.heroHeading,
            style: (isMobile ? AppTheme.h2 : AppTheme.h1)(AppColors.textWhite),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              AppConstants.heroSubtitle,
              style: AppTheme.body(AppColors.textGray),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 60),
          _buildCards(isDesktop),
          const SizedBox(height: 60),
          _buildStats(isMobile),
        ],
      ),
    );
  }

  Widget _buildCards(bool isDesktop) {
    final cards = AppConstants.heroCards
        .map((c) => FeatureCard(
              icon: c['icon'] as IconData,
              title: c['title'] as String,
              description: c['desc'] as String,
            ))
        .toList();

    if (isDesktop) {
      return Row(
        children: cards
            .map((card) => Expanded(child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: card,
                )))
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

  Widget _buildStats(bool isMobile) {
    final statWidgets = AppConstants.stats
        .map((s) => StatBadge(
              value: s['value']!,
              label: s['label']!,
            ))
        .toList();

    if (isMobile) {
      return Wrap(
        spacing: 32,
        runSpacing: 24,
        alignment: WrapAlignment.center,
        children: statWidgets,
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 40),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: statWidgets,
      ),
    );
  }
}
