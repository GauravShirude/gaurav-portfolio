import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// Wraps every section with consistent max-width + padding + optional
/// background color, and attaches the GlobalKey used for scroll-to-section.
class SectionWrapper extends StatelessWidget {
  final GlobalKey sectionKey;
  final Widget child;
  final Color background;
  final EdgeInsetsGeometry? extraPadding;

  const SectionWrapper({
    super.key,
    required this.sectionKey,
    required this.child,
    this.background = AppColors.background,
    this.extraPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      width: double.infinity,
      color: background,
      padding:
          extraPadding ??
          EdgeInsets.symmetric(
            horizontal: Responsive.hPadding(context),
            vertical: Responsive.isMobile(context) ? 56 : 90,
          ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.maxContentWidth(context),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// "SECTION LABEL" small red eyebrow + big white heading, matching the
/// hero's "Hello, / My Name is / <Name>" typographic hierarchy.
class SectionHeading extends StatelessWidget {
  final String eyebrow;
  final String title;
  final bool centered;

  const SectionHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: const TextStyle(
            color: AppColors.accent,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w800,
            fontSize: isMobile ? 30 : 42,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

/// Small bullet row used for lists like "Current Responsibilities".
class BulletLine extends StatelessWidget {
  final String text;
  const BulletLine({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6, right: 12),
            child: Icon(Icons.circle, size: 7, color: AppColors.accent),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15.5,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rounded tag/chip, used for "Key Strengths".
class TagChip extends StatelessWidget {
  final String label;
  const TagChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.accent.withOpacity(0.6)),
        borderRadius: BorderRadius.circular(30),
        color: AppColors.surface,
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// A stat/number highlight card e.g. "15+ Years Experience".
class StatCard extends StatelessWidget {
  final String value;
  final String label;
  const StatCard({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 14),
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
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

/// Card with a title + icon + list of bullet points, used across Value
/// Proposition / Business Plan / Why Director sections.
class InfoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> points;
  final double? width;

  const InfoCard({
    super.key,
    required this.title,
    required this.icon,
    required this.points,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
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
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.accent, size: 22),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          ...points.map((p) => BulletLine(text: p)),
        ],
      ),
    );
  }
}
