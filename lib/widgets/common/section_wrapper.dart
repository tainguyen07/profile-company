import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import 'responsive_builder.dart';

class SectionWrapper extends StatelessWidget {
  final Color backgroundColor;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final String? sectionKey;

  const SectionWrapper({
    super.key,
    required this.backgroundColor,
    required this.child,
    this.padding,
    this.sectionKey,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBuilder.isMobile(context);
    final defaultPadding = EdgeInsets.symmetric(
      horizontal: isMobile ? 20 : 40,
      vertical: isMobile ? 60 : 100,
    );

    return Container(
      key: sectionKey != null ? GlobalObjectKey(sectionKey!) : null,
      width: double.infinity,
      color: backgroundColor,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.maxContent),
          child: Padding(
            padding: padding ?? defaultPadding,
            child: child,
          ),
        ),
      ),
    );
  }
}
