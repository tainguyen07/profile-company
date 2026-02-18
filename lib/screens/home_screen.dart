import 'package:flutter/material.dart';
import '../widgets/navbar/navbar.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/difference_section.dart';
import '../widgets/sections/technologies_section.dart';
import '../widgets/sections/services_section.dart';
import '../widgets/sections/portfolio_section.dart';
import '../widgets/sections/about_section.dart';
import '../widgets/sections/cta_section.dart';
import '../widgets/sections/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  final _sectionKeys = {
    'Home': const GlobalObjectKey('Home'),
    'Services': const GlobalObjectKey('Services'),
    'Portfolio': const GlobalObjectKey('Portfolio'),
    'About': const GlobalObjectKey('About'),
    'Contact': const GlobalObjectKey('Contact'),
  };

  void _scrollToSection(String section) {
    final key = _sectionKeys[section];
    if (key == null) return;

    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const SizedBox(height: 72), // space for navbar
                const HeroSection(),
                const DifferenceSection(),
                const TechnologiesSection(),
                const ServicesSection(),
                const PortfolioSection(),
                const AboutSection(),
                CtaSection(key: _sectionKeys['Contact']),
                FooterSection(onNavTap: _scrollToSection),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Navbar(onNavTap: _scrollToSection),
          ),
        ],
      ),
    );
  }
}
