import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';
import '../common/responsive_builder.dart';

class Navbar extends StatelessWidget {
  final Function(String) onNavTap;

  const Navbar({super.key, required this.onNavTap});

  Future<void> _launchEmail() async {
    final uri = Uri(scheme: 'mailto', path: AppConstants.email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.bgDark.withValues(alpha: 0.95),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.maxContent),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 40,
              vertical: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLogo(),
                if (isMobile)
                  IconButton(
                    icon: const Icon(Icons.menu, color: AppColors.textWhite),
                    onPressed: () => _openDrawer(context),
                  )
                else ...[
                  Row(
                    children: AppConstants.navItems
                        .map((item) => _buildNavLink(item))
                        .toList(),
                  ),
                  _buildCtaButton(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Stack',
          style: AppTheme.h3(AppColors.textWhite),
        ),
        Text(
          'Labs',
          style: AppTheme.h3(AppColors.accent),
        ),
      ],
    );
  }

  Widget _buildNavLink(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: () => onNavTap(label),
        hoverColor: Colors.transparent,
        child: Text(
          label,
          style: AppTheme.bodySmall(AppColors.textGray),
        ),
      ),
    );
  }

  Widget _buildCtaButton() {
    return ElevatedButton(
      onPressed: _launchEmail,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.textDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
      child: Text(
        'Start a Project',
        style: AppTheme.label(AppColors.textDark),
      ),
    );
  }

  void _openDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.elevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textGray,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            ...AppConstants.navItems.map(
              (item) => ListTile(
                title: Text(item, style: AppTheme.body(AppColors.textWhite)),
                onTap: () {
                  Navigator.pop(ctx);
                  onNavTap(item);
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  _launchEmail();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.textDark,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Start a Project',
                  style: AppTheme.label(AppColors.textDark),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
