import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/section_wrapper.dart';
import '../common/responsive_builder.dart';

class CtaSection extends StatelessWidget {
  const CtaSection({super.key});

  Future<void> _launchEmail() async {
    final uri = Uri(scheme: 'mailto', path: AppConstants.email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);

    return SectionWrapper(
      backgroundColor: AppColors.bgDark,
      child: Container(
        padding: EdgeInsets.all(isMobile ? 32 : 60),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: Column(
          children: [
            Text(
              'Get Started And Let Your\nBusiness Grow With Us',
              style: (isMobile ? AppTheme.h2 : AppTheme.h1)(AppColors.textWhite),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Text(
                'Ready to build your next mobile app? Let\'s discuss your project and create something amazing together.',
                style: AppTheme.body(AppColors.textGray),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _launchEmail,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.textDark,
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text('Get Started', style: AppTheme.label(AppColors.textDark)),
            ),
          ],
        ),
      ),
    );
  }
}
