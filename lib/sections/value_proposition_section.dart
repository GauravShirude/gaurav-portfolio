import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class ValuePropositionSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const ValuePropositionSection({super.key, required this.sectionKey});

  static const _items = [
    (
      Icons.business_center_outlined,
      'Business-First Approach',
      'A business-first approach to Data & AI transformation, keeping outcomes ahead of technology for its own sake.'
    ),
    (
      Icons.handshake_outlined,
      'Consulting & Commercial Acumen',
      'Strong consulting and commercial acumen built across 15+ years of client-facing engagements.'
    ),
    (
      Icons.show_chart,
      'Strategic Account Growth',
      'Proven ability to grow strategic client accounts through cross-selling, upselling and long-term planning.'
    ),
    (
      Icons.flag_outlined,
      'End-to-End Ownership',
      'End-to-end ownership from sales through to successful delivery — a single point of accountability.'
    ),
    (
      Icons.auto_awesome_outlined,
      'Reusable AI Accelerators',
      'A focus on creating reusable assets and AI accelerators that compound value across engagements.'
    ),
    (
      Icons.diversity_3_outlined,
      'Collaborative Leadership',
      'A collaborative leadership style with a strong emphasis on developing people and building future leaders.'
    ),
    (
      Icons.lightbulb_outline,
      'Technology to Business Value',
      'The ability to translate emerging technologies into clear, measurable business value for clients.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final columns = isMobile ? 1 : (isTablet ? 2 : 3);

    return SectionWrapper(
      sectionKey: sectionKey,
      background: AppColors.backgroundAlt,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Value Proposition',
            title: 'What I Bring',
          ),
          const SizedBox(height: 36),
          LayoutBuilder(builder: (context, constraints) {
            final spacing = 20.0;
            final cardWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: _items
                  .map((item) => SizedBox(
                        width: cardWidth,
                        child: _ValueCard(
                          icon: item.$1,
                          title: item.$2,
                          description: item.$3,
                        ),
                      ))
                  .toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _ValueCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<_ValueCard> createState() => _ValueCardState();
}

class _ValueCardState extends State<_ValueCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: hover ? AppColors.accent : AppColors.divider,
            width: hover ? 1.3 : 1,
          ),
          boxShadow: hover
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(widget.icon, color: AppColors.accent, size: 28),
            const SizedBox(height: 16),
            Text(
              widget.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
