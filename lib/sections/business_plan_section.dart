import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/shared.dart';

class BusinessPlanSection extends StatelessWidget {
  final GlobalKey sectionKey;
  const BusinessPlanSection({super.key, required this.sectionKey});

  static const _twelveMonth = [
    'Expand existing accounts through cross-selling and AI-led offerings.',
    'Win new enterprise clients.',
    'Build a repeatable AI and Data consulting capability with reusable assets.',
    'Improve delivery margins through standardization and automation.',
    'Strengthen client satisfaction and long-term executive relationships.',
    'Mentor and develop future consulting leaders within the practice.',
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
          const SectionHeading(
            eyebrow: 'Business Plan',
            title: 'Roadmap to Impact',
          ),
          const SizedBox(height: 40),
          _Timeline(isMobile: isMobile),
          const SizedBox(height: 48),
          InfoCard(
            title: '12-Month Success Metrics',
            icon: Icons.emoji_events_outlined,
            points: _twelveMonth,
            width: isMobile ? null : Responsive.maxContentWidth(context) * 0.72,
          ),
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
      '3 Months',
      'Foundation & Listening',
      [
        'Deep-dive into existing accounts, teams and delivery pipelines.',
        'Build relationships with key CXO stakeholders and internal leadership.',
        'Identify quick-win cross-sell and upsell opportunities.',
      ],
    ),
    (
      '6 Months',
      'Momentum & Capability Building',
      [
        'Launch first reusable AI accelerators / assets into active engagements.',
        'Convert early pipeline into signed enterprise opportunities.',
        'Stand up standardized delivery governance across accounts.',
      ],
    ),
    (
      '12 Months',
      'Scaled Growth & Practice Impact',
      [
        'Demonstrable account growth and new enterprise client wins.',
        'A repeatable, asset-led consulting capability in place.',
        'Improved delivery margins and a strengthened leadership bench.',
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
              (e) => _MilestoneCardMobile(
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
              child: _MilestoneCardDesktop(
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

class _MilestoneCardDesktop extends StatelessWidget {
  final int index;
  final (String, String, List<String>) data;
  final bool isLast;
  const _MilestoneCardDesktop({
    required this.index,
    required this.data,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: isLast ? 0 : 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    color: AppColors.divider,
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
          const SizedBox(height: 12),
          ...data.$3.map((p) => BulletLine(text: p)),
        ],
      ),
    );
  }
}

class _MilestoneCardMobile extends StatelessWidget {
  final int index;
  final (String, String, List<String>) data;
  final bool isLast;
  const _MilestoneCardMobile({
    required this.index,
    required this.data,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 28),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: AppColors.divider,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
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
                    const SizedBox(height: 10),
                    ...data.$3.map((p) => BulletLine(text: p)),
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
