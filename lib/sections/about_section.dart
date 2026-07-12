import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class AboutSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const AboutSection({super.key, required this.sectionKey});

  static const _summary =
      'Data, Analytics & AI Consulting Leader with 15+ years of experience in '
      'consulting and digital transformation. Currently working as an Associate '
      'Director at PwC, leading strategic Data & AI engagements — from client '
      'advisory and solutioning to delivery, account growth and practice '
      'development. Proven track record of managing large, complex '
      'transformation programs from strategy through execution, with a strong '
      'focus on business outcomes leveraging Data, AI, GenAI and Cloud '
      'technologies.';

  static const _responsibilities = [
    'Own end-to-end delivery of strategic client engagements.',
    'Manage and grow key client accounts.',
    'Drive business development through cross-selling and upselling.',
    'Lead proposal development, solutioning and client presentations.',
    'Manage project commercials including P&L, revenue realization and collections.',
    'Build trusted relationships with CXO and senior business stakeholders.',
    'Lead multidisciplinary teams across Data Engineering, Analytics, AI and Visualization.',
    'Ensure delivery governance, quality and risk management.',
    'Mentor and develop team members within the practice.',
  ];

  static const _leadership = [
    'Leading multiple concurrent engagements.',
    'Managing cross-functional consulting teams.',
    'Driving collaboration across business, technology and delivery teams.',
    'Coaching managers and senior consultants.',
    'Building a high-performance delivery culture.',
    'Managing executive stakeholder communication.',
  ];

  static const _bizDev = [
    'Identify and convert new business opportunities.',
    'Expand existing client accounts.',
    'Develop strategic account growth plans.',
    'Lead proposal responses and client workshops.',
    'Drive AI and Analytics-led transformation opportunities.',
    'Collaborate with alliance and partner teams.',
  ];

  static const _strengths = [
    'Strategic Consulting',
    'Executive Stakeholder Management',
    'Practice Building',
    'Revenue Growth',
    'Client Relationship Management',
    'Commercial Ownership',
    'Delivery Excellence',
    'Team Leadership',
    'Innovation',
    'AI-led Business Transformation',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: sectionKey,
      background: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(eyebrow: 'About Me', title: 'Executive Summary'),
          const SizedBox(height: 24),
          Text(
            _summary,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 32),

          // --- Stat highlights ---
          Wrap(
            spacing: 18,
            runSpacing: 18,
            children: const [
              StatCard(value: '15+', label: 'Years of\nExperience'),
              StatCard(value: '₹10Cr', label: 'Annual Revenue\nManaged'),
              StatCard(value: '25+', label: 'Team Members\nLed'),
              StatCard(value: '4 Yrs', label: 'Consecutive Perfect\nClient Scores'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Icon(Icons.school_outlined, color: AppColors.accent, size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Executive MBA from XLRI — a blend of business and technology leadership.',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),

          // --- Responsibilities / Leadership / Business dev cards ---
          _CardGrid(
            isMobile: isMobile,
            cards: [
              InfoCard(
                title: 'Current Responsibilities',
                icon: Icons.work_outline,
                points: _responsibilities,
              ),
              InfoCard(
                title: 'Leadership Experience',
                icon: Icons.groups_outlined,
                points: _leadership,
              ),
              InfoCard(
                title: 'Business Development',
                icon: Icons.trending_up,
                points: _bizDev,
              ),
            ],
          ),
          const SizedBox(height: 48),

          Text(
            'KEY STRENGTHS',
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _strengths.map((s) => TagChip(label: s)).toList(),
          ),
        ],
      ),
    );
  }
}

/// Lays cards out in 3 columns on desktop, 2 on tablet, 1 on mobile.
class _CardGrid extends StatelessWidget {
  final bool isMobile;
  final List<Widget> cards;
  const _CardGrid({required this.isMobile, required this.cards});

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        children: cards
            .map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: SizedBox(width: double.infinity, child: c),
                ))
            .toList(),
      );
    }
    return LayoutBuilder(builder: (context, constraints) {
      final isTablet = Responsive.isTablet(context);
      final columns = isTablet ? 2 : cards.length;
      final spacing = 20.0;
      final cardWidth =
          (constraints.maxWidth - spacing * (columns - 1)) / columns;
      return Wrap(
        spacing: spacing,
        runSpacing: 20,
        children: cards
            .map((c) => SizedBox(
                  width: cardWidth,
                  child: c,
                ))
            .toList(),
      );
    });
  }
}
