import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class BusinessPlanSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const BusinessPlanSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionWrapper(
      sectionKey: sectionKey,
      background: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Business Plan',
            title: 'Roadmap to Impact',
          ),
          const SizedBox(height: 48),
          _Timeline(isMobile: isMobile),
        ],
      ),
    );
  }
}

/// Small labeled list ("KEY OBJECTIVES" / "EXPECTED OUTCOMES") with no card
/// background — just a small heading (icon + label) followed by bullets, so
/// the roadmap reads as a continuous timeline rather than stacked cards.
class _LabeledList extends StatelessWidget {
  final String label;
  final IconData icon;
  final List<String> points;

  const _LabeledList({
    required this.label,
    required this.icon,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surface.withOpacity(.95),
            AppColors.surface.withOpacity(.82),
          ],
        ),
        border: Border.all(
          color: AppColors.accent.withOpacity(.18),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.12),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: AppColors.accent),
              const SizedBox(width: 7),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 11.5,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...points.map((p) => BulletLine(text: p)),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  final bool isMobile;
  const _Timeline({required this.isMobile});

  static const _milestones = [
    (
      'First 3 Months',
      'Foundation & Assessment',
      [
        'Understand the West Zone business, client portfolio, ongoing engagements, and team capabilities.',
        'Meet key clients and strengthen executive relationships.',
        'Connect with internal leadership and build relationships with internal teams.',
        'Assess delivery maturity, governance, utilization, and capability gaps.',
        'Identify high-potential growth accounts and immediate opportunities.',

        'Understand existing accelerators and knowledge repository.',
      ],
      [
        'Clear regional strategy and operating model.',
        'Strong stakeholder relationships in West Zone existing accounts.',
        'Growth pipeline identified.',
        'Initial AI accelerator roadmap created.',
      ],
    ),
    (
      'First 6 Months',
      'Execution & Growth',
      [
        'Drive strategic transformation programs for key clients.',
        'Expand existing client relationships and develop new opportunities.',
        'Build and strengthen the West Zone team through mentoring, capability development and hiring.',
        'Develop the Accelerated Delivery Framework / Tool to standardize implementations.',
        'Increase collaboration across service lines to drive integrated solutions and cross-selling.',
        'Identify and build quick-win AI accelerators and reusable assets.',
      ],
      [
        'Increased revenue pipeline and client wins.',
        'Improved delivery consistency and governance.',
        'Stronger cross-functional collaboration.',
        'Reusable assets contributing to delivery efficiency.',
        'Enhanced team capability.',
      ],
    ),
    (
      'First 12 Months',
      'Scale & Leadership',
      [
        'Leverage existing external connects to secure new opportunities.',
        'Scale strategic accounts and expand into new industries.',
        'Institutionalize the Accelerated Delivery Framework across engagements.',
        'Develop industry-specific AI/GenAI solutions and demonstration platforms.',
        'Build a mature portfolio of reusable accelerators and MVPs.',
        'Achieve operational excellence through governance, quality metrics, and continuous improvement in West Zone.',
        'Strengthen regional brand through thought leadership, client success stories, and internal collaboration.',
      ],
      [
        'Successfully onboard existing clients post cooling-off period and strengthen strategic client relationships.',
        'Demonstrate strong revenue growth and build a robust revenue pipeline for the West Zone.',
        'Highly scalable delivery model.',
        'Strong innovation pipeline and AI assets.',
        'High-performing team for West Zone.',
        'Sustainable growth and improved profitability.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        children: _milestones
            .asMap()
            .entries
            .map(
              (e) => _MilestoneMobile(
                index: e.key,
                data: e.value,
                isLast: e.key == _milestones.length - 1,
              ),
            )
            .toList(),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _milestones
          .asMap()
          .entries
          .map(
            (e) => Expanded(
              child: _MilestoneDesktop(
                index: e.key,
                data: e.value,
                isLast: e.key == _milestones.length - 1,
              ),
            ),
          )
          .toList(),
    );
  }
}

class _MilestoneDesktop extends StatelessWidget {
  final int index;
  final (String, String, List<String>, List<String>) data;
  final bool isLast;
  const _MilestoneDesktop({
    required this.index,
    required this.data,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: isLast ? 0 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Node on the connecting roadmap line.
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.accent,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 3,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            data.$1,
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
              fontSize: 14,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            data.$2,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _LabeledList(
            label: 'Key Objectives',
            icon: Icons.flag_outlined,
            points: data.$3,
          ),
          const SizedBox(height: 20),
          Container(height: 1, color: AppColors.divider),
          const SizedBox(height: 20),
          _LabeledList(
            label: 'Expected Outcomes',
            icon: Icons.check_circle_outline,
            points: data.$4,
          ),
        ],
      ),
    );
  }
}

class _MilestoneMobile extends StatelessWidget {
  final int index;
  final (String, String, List<String>, List<String>) data;
  final bool isLast;
  const _MilestoneMobile({
    required this.index,
    required this.data,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vertical connecting line down the left, matching the
            // horizontal one on desktop.
            Column(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.accent,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 3,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.$1,
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.$2,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _LabeledList(
                      label: 'Key Objectives',
                      icon: Icons.flag_outlined,
                      points: data.$3,
                    ),
                    const SizedBox(height: 16),
                    Container(height: 1, color: AppColors.divider),
                    const SizedBox(height: 16),
                    _LabeledList(
                      label: 'Expected Outcomes',
                      icon: Icons.check_circle_outline,
                      points: data.$4,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
