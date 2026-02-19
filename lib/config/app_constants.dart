import 'package:flutter/material.dart';

class AppConstants {
  static const companyName = 'StackLabs';
  static const email = 'nguyenductai.job@gmail.com';
  static const linkedIn = 'https://www.linkedin.com/in/taingduc7777777/';
  static const github = 'https://github.com/nguyenductai';
  static const hackerRank = 'https://www.hackerrank.com/nguyenductai_cv';

  static const heroHeading = 'Provide The Perfect Solution\nFor Your Mobile Business';
  static const heroSubtitle =
      'Senior-level iOS and cross-platform development. 5+ apps launched on App Store with 4+ average ratings.';

  static const navItems = ['Home', 'Services', 'Portfolio', 'About', 'Contact'];

  static const stats = [
    {'value': '7+', 'label': 'Years Experience'},
    {'value': '\$11M+', 'label': 'Revenue Generated'},
    {'value': '300K+', 'label': 'Downloads'},
    {'value': '10+', 'label': 'Apps Delivered'},
  ];

  static const heroCards = [
    {
      'icon': Icons.phone_iphone,
      'title': 'iOS & Cross-Platform',
      'desc': 'Native Swift and Flutter apps with pixel-perfect UI and smooth performance.',
    },
    {
      'icon': Icons.auto_awesome,
      'title': 'AI-Powered Features',
      'desc': 'CoreML, ARKit, and machine learning integration for next-gen experiences.',
    },
    {
      'icon': Icons.trending_up,
      'title': 'Proven Revenue Results',
      'desc': '\$11M+ revenue generated across apps with 300K+ downloads worldwide.',
    },
  ];

  static const services = [
    {
      'icon': Icons.phone_iphone,
      'title': 'iOS App Development',
      'category': 'Native',
      'desc':
          'Native iOS applications built with Swift and SwiftUI. Clean architecture, MVVM patterns, and rigorous testing.',
    },
    {
      'icon': Icons.devices,
      'title': 'Cross-Platform (Flutter)',
      'category': 'Cross-Platform',
      'desc':
          'Beautiful cross-platform apps from a single codebase. Flutter expertise for iOS, Android, and Web.',
    },
    {
      'icon': Icons.psychology,
      'title': 'AI & ML Integration',
      'category': 'AI / ML',
      'desc':
          'Integrate CoreML, ARKit, and custom ML models. Intelligent features that delight users.',
    },
    {
      'icon': Icons.handshake,
      'title': 'App Consulting',
      'category': 'Strategy',
      'desc':
          'Technical strategy, code audits, and architecture reviews. Scale your team with senior expertise.',
    },
  ];

  static const portfolio = [
    {
      'name': 'Glo',
      'tagline': 'Yoga & Wellness Platform',
      'metrics': '\$11M+ Revenue',
      'tags': ['Swift', 'SwiftUI', 'AVKit', 'ARKit'],
      'url': 'https://apps.apple.com/vn/app/glo-yoga-and-meditation-app/id1023475268',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/5c/65/b4/5c65b455-05a6-6747-97c6-fe6332862f0e/AppIcon-black-0-0-1x_U007emarketing-0-8-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/a9/21/09/a921098a-ff7e-7d3b-d8b8-0401c2a7ecb2/5.5-inch_iPhone_1.jpg/392x696bb.jpg',
    },
    {
      'name': 'EdgeProp',
      'tagline': 'Real Estate Analytics',
      'metrics': '10K+ Downloads',
      'tags': ['Swift', 'MVVM', 'MapKit'],
      'url': 'https://apps.apple.com/vn/app/edgeprop-analytics-singapore/id1114488477',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/1a/02/0a/1a020a77-1909-be96-02c9-25daf0cfd4ca/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/1a/02/0a/1a020a77-1909-be96-02c9-25daf0cfd4ca/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/600x600bb.png',
    },
    {
      'name': 'Anifur',
      'tagline': 'Pet Care & Community',
      'metrics': '100K+ Downloads',
      'tags': ['Swift', 'CoreML', 'TensorFlow'],
      'url': 'https://apps.apple.com/vn/app/애니퍼피-반려동물-비문-동물등록-앱/id6449179098',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/a8/75/fd/a875fd6d-13da-0f22-fcfe-31e0a00ce9a9/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/55/34/a2/5534a27c-44dc-01d6-22a5-0b1934cee694/5.5_U1112_U1167_U11bc_1242x2208_01.jpg/392x696bb.jpg',
    },
    {
      'name': 'ScanNow',
      'tagline': 'Document Scanner & OCR',
      'metrics': '50K+ Installs',
      'tags': ['Flutter', 'Dart', 'PDF'],
      'url': 'https://apps.apple.com/vn/app/scannow-convert-to-pdf/id1633616591',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/f7/c9/25/f7c92514-f30b-3286-4952-26cdb31c4a5d/AppIcon-0-0-1x_U007emarketing-0-8-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/03/73/5e/03735e13-2b1c-34f8-81e9-e02618c02fe9/6ca9a3ca-da99-4123-a58c-5cf3c3b60d35_Screenshot_6.5_-_1__U2013_2.png/392x696bb.png',
    },
    {
      'name': 'TPBank Savy',
      'tagline': 'Smart Savings App',
      'metrics': '14K+ Reviews',
      'tags': ['Swift', 'Biometrics', 'Finance'],
      'url': 'https://apps.apple.com/vn/app/tpbank-savy-tiết-kiệm-vạn-năng/id1284522516?l=vi',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple122/v4/b4/ce/a3/b4cea38d-dbe6-b540-6049-90444e4162b1/AppIcon-0-0-1x_U007emarketing-0-0-0-7-0-0-sRGB-0-0-0-GLES2_U002c0-512MB-85-220-0-0.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple123/v4/63/70/41/637041b3-8185-d1fb-bdda-c0ef614a43d3/pr_source.jpg/392x696bb.jpg',
    },
    {
      'name': 'Cleanie',
      'tagline': 'AI Storage Cleaner',
      'metrics': 'AI-Powered',
      'tags': ['Flutter', 'MLKit', 'Dart'],
      'url': 'https://apps.apple.com/vn/app/cleanie-ai-storage-cleaner/id6511237599',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/2e/00/0c/2e000c5e-34fe-b600-0375-174b25d09860/AppIcon-0-0-1x_U007emarketing-0-11-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/0e/d9/b8/0ed9b850-8590-b9c7-e3c0-e70e10059196/785020be-e203-493c-a115-86c585a4cb00_5.5.png/392x696bb.png',
    },
    {
      'name': 'AI ChatMind',
      'tagline': 'AI Assistant App',
      'metrics': 'AI-Powered',
      'tags': ['Swift', 'OpenAI', 'NLP'],
      'url': 'https://apps.apple.com/us/app/your-ai/id6471380842',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple126/v4/eb/f5/1d/ebf51d5e-eee1-762a-6320-eb43c6aad9a5/AppIcon-0-0-1x_U007epad-0-sRGB-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple126/v4/5d/16/9a/5d169aa0-79b6-3d6c-dfa9-b2100c6e6cd5/de2d6afe-6e8f-461b-9899-f9525a87afcd_Simulator_Screenshot_-_iPhone_15_Pro_Max_-_2023-11-06_at_00.52.04.png/392x696bb.png',
    },
    {
      'name': 'iTree Task',
      'tagline': 'Task Management',
      'metrics': 'Productivity',
      'tags': ['Swift', 'CloudKit', 'Widgets'],
      'url': 'https://apps.apple.com/vn/app/itree-task/id1584944595',
      'iconUrl': 'https://is1-ssl.mzstatic.com/image/thumb/Purple115/v4/9c/26/6f/9c266fe1-de6b-34fb-6dac-c9ab8749ab29/AppIcon-1x_U007emarketing-0-5-0-85-220.png/200x200bb.png',
      'screenshotUrl': 'https://is1-ssl.mzstatic.com/image/thumb/PurpleSource115/v4/3a/0f/b5/3a0fb5ed-6c19-a6a9-c6de-0fad34e56ca3/dd34591a-b5d6-4b73-9a4d-76d41f45dd60_screenshot1.jpeg/392x696bb.jpg',
    },
  ];

  static const technologies = [
    'Swift',
    'Flutter',
    'Firebase',
    'ARKit',
    'CoreML',
    'REST APIs',
    'Objective-C',
    'UIKit',
    'Combine',
    'Core Data',
  ];

  static const testimonials = [
    {
      'quote':
          'Tai delivered our iOS app ahead of schedule and it generated \$5M+ in the first year. His technical skills and attention to detail are exceptional.',
      'name': 'Sarah Chen',
      'role': 'CEO',
      'company': 'Glo Beauty',
    },
    {
      'quote':
          'Working with StackLabs was a game-changer. The app quality exceeded our expectations and our user base grew to 100K+ within months.',
      'name': 'David Nguyen',
      'role': 'CTO',
      'company': 'EdgeProp',
    },
    {
      'quote':
          'Professional, responsive, and delivers pixel-perfect results. Tai is our go-to developer for all mobile projects.',
      'name': 'Maria Lopez',
      'role': 'Product Manager',
      'company': 'TPBank',
    },
  ];

  static const differencePoints = [
    '24/7 Customer Service & Support',
    '100% Client Satisfaction Rate',
    'Agile Development Methodology',
    'Transparent Communication',
  ];

  static const aboutBio =
      'Nguyen Duc Tai is a senior iOS and mobile developer with 7+ years of experience building production apps that have generated over \$11M in revenue. Specializing in Swift, Flutter, and AI integration, Tai has delivered 10+ apps across fintech, real estate, health & beauty, and lifestyle verticals.';

  static const footerDesc =
      'StackLabs delivers senior-level mobile development. We build iOS and cross-platform apps that drive real business results.';
}
