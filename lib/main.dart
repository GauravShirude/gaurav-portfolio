import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'widgets/nav_bar.dart';
import 'sections/home_section.dart';
import 'sections/about_section.dart';
import 'sections/value_proposition_section.dart';
import 'sections/business_plan_section.dart';
import 'sections/why_director_section.dart';
import 'sections/footer_section.dart';

void main() {
  runApp(const PortfolioApp());
}

const String kFullName = 'Gaurav Shirude';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$kFullName | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.dark(
          primary: AppColors.accent,
          secondary: AppColors.accent,
          surface: AppColors.surface,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _valuePropKey = GlobalKey();
  final GlobalKey _businessPlanKey = GlobalKey();
  final GlobalKey _whyDirectorKey = GlobalKey();

  late final List<NavItem> _navItems = [
    NavItem('Home', _homeKey),
    NavItem('About', _aboutKey),
    NavItem('Value Proposition', _valuePropKey),
    NavItem('Business Plan', _businessPlanKey),
    NavItem('Why Director', _whyDirectorKey),
  ];

  void _scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: NavDrawer(items: _navItems, onNavTap: _scrollToSection),
      body: Stack(
        children: [
          // Scrollable page content.
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HomeSection(
                  sectionKey: _homeKey,
                  onResumeTap: () async {
                    final anchor =
                        html.AnchorElement(
                            href: 'assets/pdf/Gaurav Shirude CV - May 26.pdf',
                          )
                          ..target = '_blank'
                          ..download = 'Gaurav Shirude CV - May 26.pdf'
                          ..click();
                  },
                  onAboutTap: () => _scrollToSection(_aboutKey),
                ),
                AboutSection(sectionKey: _aboutKey),
                ValuePropositionSection(sectionKey: _valuePropKey),
                BusinessPlanSection(sectionKey: _businessPlanKey),
                WhyDirectorSection(sectionKey: _whyDirectorKey),
                const FooterSection(fullName: kFullName),
              ],
            ),
          ),
          // Fixed nav bar overlaid on top, transparent-over-hero like the
          // reference design.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              items: _navItems,
              onNavTap: _scrollToSection,
              fullName: kFullName,
            ),
          ),
        ],
      ),
    );
  }
}
