import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/responsive_builder.dart';

class FooterSection extends StatelessWidget {
  final Function(String) onNavTap;

  const FooterSection({super.key, required this.onNavTap});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchEmail() async {
    final uri = Uri(scheme: 'mailto', path: AppConstants.email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final isDesktop = ResponsiveBuilder.isDesktop(context);

    return Container(
      width: double.infinity,
      color: AppColors.bgDark,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 40,
              vertical: 60,
            ),
            child: Column(
              children: [
                const Divider(color: AppColors.borderSubtle, height: 1),
                const SizedBox(height: 48),
                isDesktop
                    ? _buildDesktopFooter()
                    : _buildMobileFooter(),
                const SizedBox(height: 48),
                const Divider(color: AppColors.borderSubtle, height: 1),
                const SizedBox(height: 24),
                _buildBottom(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _buildBrand()),
        const SizedBox(width: 60),
        Expanded(child: _buildQuickLinks()),
        Expanded(child: _buildConnect()),
      ],
    );
  }

  Widget _buildMobileFooter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBrand(),
        const SizedBox(height: 32),
        _buildQuickLinks(),
        const SizedBox(height: 32),
        _buildConnect(),
      ],
    );
  }

  Widget _buildBrand() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Stack', style: AppTheme.h3(AppColors.textWhite)),
            Text('Labs', style: AppTheme.h3(AppColors.accent)),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          AppConstants.footerDesc,
          style: AppTheme.body(AppColors.textGray),
        ),
      ],
    );
  }

  Widget _buildQuickLinks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Links', style: AppTheme.h3(AppColors.textWhite)),
        const SizedBox(height: 16),
        ...AppConstants.navItems.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () => onNavTap(item),
              hoverColor: Colors.transparent,
              child: Text(item, style: AppTheme.body(AppColors.textGray)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConnect() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Let's Stay Connected", style: AppTheme.h3(AppColors.textWhite)),
        const SizedBox(height: 16),
        InkWell(
          onTap: _launchEmail,
          hoverColor: Colors.transparent,
          child: Text(
            AppConstants.email,
            style: AppTheme.body(AppColors.accent),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _socialIcon(Icons.link, AppConstants.linkedIn),
            const SizedBox(width: 12),
            _socialIcon(Icons.code, AppConstants.github),
          ],
        ),
      ],
    );
  }

  Widget _socialIcon(IconData icon, String url) {
    return InkWell(
      onTap: () => _launch(url),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: Icon(icon, color: AppColors.textGray, size: 20),
      ),
    );
  }

  Widget _buildBottom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '\u00a9 2026 StackLabs. All rights reserved.',
          style: AppTheme.bodySmall(AppColors.textGray),
        ),
      ],
    );
  }
}
