import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class ValuePropositionSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const ValuePropositionSection({super.key, required this.sectionKey});

  static const _locations = ['Mumbai', 'Ahmedabad', 'Bengaluru', 'Kolkata'];

  static const _items = [
    (
      Icons.groups_outlined,
      'Multi-City Expert Team',
      'A team of 10+ experienced professionals across Mumbai, Ahmedabad, Bengaluru and Kolkata, with expertise spanning Data, Analytics, AI, Data Engineering, Project Management and Front-end Development.',
    ),
    (
      Icons.handshake_outlined,
      'Enterprise Client Relationships',
      'Existing enterprise client relationships that support business growth, account expansion and long-term strategic partnerships.',
    ),
    (
      Icons.diversity_3_outlined,
      'Multidisciplinary Team Leadership',
      'Proven experience building and leading multidisciplinary teams to deliver end-to-end Analytics, Data, AI and digital transformation programs.',
    ),
    (
      Icons.auto_awesome_outlined,
      'Reusable Accelerators & AI Assets',
      'Developing reusable accelerators, Proof of Concepts (POCs) and AI assets to improve delivery efficiency, innovation and scalability.',
    ),
    (
      Icons.verified_outlined,
      'Consistent Delivery Excellence',
      'Delivering end-to-end projects with consistently high customer satisfaction and strong delivery performance over multiple years.',
    ),
    (
      Icons.dashboard_customize_outlined,
      'Concurrent Program Management',
      'Managing multiple strategic projects simultaneously while ensuring quality, governance and timely execution.',
    ),
    (
      Icons.call_split_outlined,
      'Cross-Selling Growth',
      'Driving cross-selling opportunities by leveraging existing client relationships to expand Data & Analytics services across multiple business units and service lines.',
    ),
    (
      Icons.trending_up,
      'Upselling & New Business',
      'Driving upselling and new business opportunities by identifying emerging client needs, proposing value-added Data and Analytics solutions, and expanding strategic client accounts.',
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
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Icon(
                  Icons.location_on_outlined,
                  color: AppColors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Team footprint:',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    for (final city in _locations) TagChip(label: city),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final spacing = 20.0;
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: _items
                    .map(
                      (item) => SizedBox(
                        width: cardWidth,
                        height: 240,
                        child: _ValueCard(
                          icon: item.$1,
                          title: item.$2,
                          description: item.$3,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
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
