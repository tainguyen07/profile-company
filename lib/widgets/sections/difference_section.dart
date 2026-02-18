import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class DifferenceSection extends StatelessWidget {
  const DifferenceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgLight,
      child: isDesktop ? _buildDesktop() : _buildMobile(isMobile),
    );
  }

  Widget _buildDesktop() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildLeft()),
        const SizedBox(width: 60),
        Expanded(child: _buildRight()),
      ],
    );
  }

  Widget _buildMobile(bool isMobile) {
    return Column(
      children: [
        _buildLeft(),
        const SizedBox(height: 40),
        _buildRight(),
      ],
    );
  }

  Widget _buildLeft() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '100%',
          style: AppTheme.stat(AppColors.accent),
        ),
        const SizedBox(height: 12),
        Text(
          'Provide the best service\nevery time',
          style: AppTheme.h2(AppColors.textDark),
        ),
        const SizedBox(height: 24),
        ...AppConstants.differencePoints.map(
          (point) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.check, size: 14, color: AppColors.textDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(point, style: AppTheme.body(AppColors.textDarkSec)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMethodStep(String number, String label) {
    return Column(
      children: [
        Text(number, style: AppTheme.label(AppColors.accent)),
        const SizedBox(height: 2),
        Text(label, style: AppTheme.bodySmall(AppColors.textDarkSec)),
      ],
    );
  }

  Widget _buildRight() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.bgMuted,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.handshake, color: AppColors.accent, size: 28),
          ),
          const SizedBox(height: 20),
          Text(
            'Cultivating Strong Partnerships',
            style: AppTheme.h3(AppColors.textDark),
          ),
          const SizedBox(height: 12),
          Text(
            'We believe in long-term collaboration. Our clients become partners as we work together to build products that make a real impact in the market.',
            style: AppTheme.body(AppColors.textDarkSec),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildMethodStep('01', 'Discovery'),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 14, color: AppColors.textDarkSec),
              const SizedBox(width: 8),
              _buildMethodStep('02', 'Design'),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 14, color: AppColors.textDarkSec),
              const SizedBox(width: 8),
              _buildMethodStep('03', 'Develop'),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 14, color: AppColors.textDarkSec),
              const SizedBox(width: 8),
              _buildMethodStep('04', 'Deploy'),
            ],
          ),
        ],
      ),
    );
  }
}
