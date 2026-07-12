import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';
import '../widgets/nav_bar.dart';

class FooterSection extends StatelessWidget {
  final String fullName;
  const FooterSection({super.key, required this.fullName});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.darkSurface,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.hPadding(context),
        vertical: 40,
      ),
      child: Column(
        children: [
          InitialsLogo(fullName: fullName, fontSize: isMobile ? 15 : 18),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 24,
            runSpacing: 10,
            children: const [
              Icon(Icons.email_outlined, color: Colors.white70, size: 18),
              Icon(Icons.phone_outlined, color: Colors.white70, size: 18),
              Icon(Icons.link, color: Colors.white70, size: 18),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '© ${DateTime.now().year} $fullName. All rights reserved.',
            style: const TextStyle(color: Colors.white70, fontSize: 12.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
