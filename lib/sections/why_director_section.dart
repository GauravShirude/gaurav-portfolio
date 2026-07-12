import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class WhyDirectorSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const WhyDirectorSection({super.key, required this.sectionKey});

  static const _reasons = [
    (
      Icons.trending_up,
      'Already Operating Beyond the Role',
      'Already operating beyond a traditional delivery leadership role — taking on accountability that mirrors a Director-level mandate today.'
    ),
    (
      Icons.account_balance_wallet_outlined,
      'Delivery, Commercial & Growth Balance',
      'Deep experience balancing delivery excellence, commercial management and business growth simultaneously.'
    ),
    (
      Icons.diversity_1_outlined,
      'Long-Term Executive Relationships',
      'A demonstrated ability to build and sustain long-term executive relationships with CXO stakeholders.'
    ),
    (
      Icons.hub_outlined,
      'Strategy Meets Technology',
      'A strong blend of business strategy and technology consulting, connecting boardroom priorities to delivery execution.'
    ),
    (
      Icons.groups_2_outlined,
      'Builder of Teams & Capability',
      'A genuine passion for building high-performing teams and scalable consulting capabilities.'
    ),
    (
      Icons.rocket_launch_outlined,
      'Ready for the Mandate',
      'Ready to lead a practice with full responsibility for growth, profitability and market differentiation.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final columns = isMobile ? 1 : (isTablet ? 2 : 2);

    return SectionWrapper(
      sectionKey: sectionKey,
      background: AppColors.backgroundAlt,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Why Director',
            title: 'Ready for the\nNext Chapter',
          ),
          const SizedBox(height: 36),
          LayoutBuilder(builder: (context, constraints) {
            final spacing = 20.0;
            final cardWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: _reasons
                  .map((r) => SizedBox(
                        width: cardWidth,
                        child: _ReasonTile(
                          icon: r.$1,
                          title: r.$2,
                          description: r.$3,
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

class _ReasonTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ReasonTile({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: const Border(
          left: BorderSide(color: AppColors.accent, width: 3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.accent, size: 26),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
