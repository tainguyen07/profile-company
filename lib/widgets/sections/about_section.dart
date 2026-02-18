import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgLight,
      sectionKey: 'About',
      child: isDesktop ? _buildDesktop() : _buildMobile(isMobile),
    );
  }

  Widget _buildDesktop() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _buildAvatar()),
        const SizedBox(width: 60),
        Expanded(flex: 2, child: _buildContent()),
      ],
    );
  }

  Widget _buildMobile(bool isMobile) {
    return Column(
      children: [
        _buildAvatar(),
        const SizedBox(height: 40),
        _buildContent(),
      ],
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.bgMuted,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 2),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person, size: 64, color: AppColors.accent.withValues(alpha: 0.6)),
            const SizedBox(height: 8),
            Text('NDT', style: AppTheme.h3(AppColors.accent)),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About the Developer', style: AppTheme.label(AppColors.accent)),
        const SizedBox(height: 12),
        Text('Nguyen Duc Tai', style: AppTheme.h2(AppColors.textDark)),
        const SizedBox(height: 8),
        Text(
          'Senior iOS & Mobile Developer',
          style: AppTheme.h3(AppColors.textDarkSec),
        ),
        const SizedBox(height: 20),
        Text(AppConstants.aboutBio, style: AppTheme.body(AppColors.textDarkSec)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            _buildSkillTag('Swift'),
            _buildSkillTag('SwiftUI'),
            _buildSkillTag('Flutter'),
            _buildSkillTag('Firebase'),
            _buildSkillTag('CoreML'),
            _buildSkillTag('ARKit'),
            _buildSkillTag('MVVM'),
            _buildSkillTag('CI/CD'),
          ],
        ),
      ],
    );
  }

  Widget _buildSkillTag(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Text(skill, style: AppTheme.label(AppColors.textDark)),
    );
  }
}
