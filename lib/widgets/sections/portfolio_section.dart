import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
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
        childAspectRatio: isMobile ? 1.3 : 1.1,
      ),
      itemCount: AppConstants.portfolio.length,
      itemBuilder: (context, index) {
        final app = AppConstants.portfolio[index];
        return _PortfolioCard(
          name: app['name'] as String,
          tagline: app['tagline'] as String,
          metrics: app['metrics'] as String,
          tags: (app['tags'] as List).cast<String>(),
          url: app['url'] as String?,
          iconUrl: app['iconUrl'] as String,
          screenshotUrl: app['screenshotUrl'] as String,
          index: index,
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
  final String? url;
  final String iconUrl;
  final String screenshotUrl;
  final int index;

  const _PortfolioCard({
    required this.name,
    required this.tagline,
    required this.metrics,
    required this.tags,
    this.url,
    required this.iconUrl,
    required this.screenshotUrl,
    required this.index,
  });

  @override
  State<_PortfolioCard> createState() => _PortfolioCardState();
}

class _PortfolioCardState extends State<_PortfolioCard> {
  static const _gradients = [
    [Color(0xFFFF6B9D), Color(0xFFC44DFF)],
    [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    [Color(0xFFFFA751), Color(0xFFFFE259)],
    [Color(0xFF43E97B), Color(0xFF38F9D7)],
    [Color(0xFFA18CD1), Color(0xFFFBC2EB)],
    [Color(0xFFFA709A), Color(0xFFFEE140)],
    [Color(0xFF667EEA), Color(0xFF764BA2)],
    [Color(0xFFF093FB), Color(0xFFF5576C)],
  ];

  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = _gradients[widget.index % _gradients.length];

    return MouseRegion(
      cursor: widget.url != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.url != null
            ? () async {
                final uri = Uri.parse(widget.url!);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              }
            : null,
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.elevated : AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withValues(alpha: 0.3)
                : AppColors.borderSubtle,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  widget.screenshotUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    color: (_hovered ? AppColors.elevated : AppColors.cardDark)
                        .withValues(alpha: 0.75),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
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
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: colors,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: _hovered
                            ? [
                                BoxShadow(
                                  color: colors[0].withValues(alpha: 0.3),
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                ),
                              ]
                            : [],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          widget.iconUrl,
                          width: 44,
                          height: 44,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Icon(Icons.apps, color: Colors.white, size: 22),
                          ),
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
            ],
          ),
        ),
      ),
      ),
    );
  }
}
