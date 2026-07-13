import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

class HomeSection extends StatelessWidget {
  final GlobalKey sectionKey;
  final VoidCallback onResumeTap;
  final VoidCallback onAboutTap;

  const HomeSection({
    super.key,
    required this.sectionKey,
    required this.onResumeTap,
    required this.onAboutTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SizedBox(
      key: sectionKey,
      width: double.infinity,
      height: isMobile
          ? MediaQuery.of(context).size.height * 1.1
          : MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          /// BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset("assets/images/hero_bg.jpg", fit: BoxFit.cover),
          ),

          /// DARK OVERLAY
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withOpacity(.88),
                    Colors.black.withOpacity(.74),
                    Colors.black.withOpacity(.88),
                  ],
                ),
              ),
            ),
          ),

          /// EXISTING VERTICAL STRIPES
          if (!isMobile)
            Positioned.fill(
              child: Row(
                children: List.generate(
                  14,
                  (i) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      color: i.isEven
                          ? Colors.white.withOpacity(.018)
                          : Colors.transparent,
                    ),
                  ),
                ),
              ),
            ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: isMobile ? 30 : 40,
                left: Responsive.hPadding(context),
                right: Responsive.hPadding(context),
                bottom: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: Responsive.maxContentWidth(context),
                  ),
                  child: isMobile
                      ? _mobileLayout(context)
                      : _desktopLayout(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _desktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 6,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello,",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                ),
              ),
              const Text(
                "My Name is",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 60,
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                ),
              ),
              const Text(
                "Gaurav Shirude",
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 62,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                "Data, Analytics & AI Consulting Leader  •  15+ Years of Experience  •  Associate Director, PwC",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 40),
              Wrap(
                spacing: 18,
                children: [
                  OutlinedButton(
                    onPressed: onResumeTap,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppColors.accent,
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 36,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    child: const Text(
                      "RESUME",
                      style: TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onAboutTap,
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "KNOW MORE",
                          style: TextStyle(
                            color: Colors.white,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 70),

        Expanded(
          flex: 4,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 390,
                  height: 390,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accent.withOpacity(.08),
                  ),
                ),
                Container(
                  width: 330,
                  height: 330,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.accent, width: 5),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(.25),
                        blurRadius: 40,
                        spreadRadius: 8,
                      ),
                    ],
                    image: const DecorationImage(
                      image: AssetImage("assets/images/profile.jpeg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _mobileLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 40),
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accent, width: 4),
            image: const DecorationImage(
              image: AssetImage("assets/images/profile.jpeg"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          "Hello,",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          "My Name is",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          "Gaurav Shirude",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.accent,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Data, Analytics & AI Consulting Leader\n15+ Years of Experience\nAssociate Director, PwC",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
        ),
        const SizedBox(height: 35),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 12,
          children: [
            OutlinedButton(
              onPressed: onResumeTap,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.accent),
              ),
              child: const Text(
                "RESUME",
                style: TextStyle(color: AppColors.accent),
              ),
            ),
            TextButton(
              onPressed: onAboutTap,
              child: const Text(
                "KNOW MORE →",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
