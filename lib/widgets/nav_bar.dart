import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

class NavItem {
  final String label;
  final GlobalKey sectionKey;
  const NavItem(this.label, this.sectionKey);
}

/// Renders "M UKKAMALA V ENKATA S AI P RAKASH" style logo: first letter of
/// each word in accent color, rest in white — matching the reference image.
class InitialsLogo extends StatelessWidget {
  final String fullName;
  final double fontSize;
  const InitialsLogo({super.key, required this.fullName, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    final words = fullName.split(' ');
    final spans = <TextSpan>[];
    for (final w in words) {
      if (w.isEmpty) continue;
      spans.add(TextSpan(
        text: w.substring(0, 1),
        style: const TextStyle(color: AppColors.accent),
      ));
      spans.add(TextSpan(
        text: '${w.substring(1)} ',
        style: const TextStyle(color: Colors.white),
      ));
    }
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
        children: spans,
      ),
      overflow: TextOverflow.visible,
    );
  }
}

class NavBar extends StatelessWidget {
  final List<NavItem> items;
  final void Function(GlobalKey key) onNavTap;
  final String fullName;

  const NavBar({
    super.key,
    required this.items,
    required this.onNavTap,
    required this.fullName,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context) || Responsive.isTablet(context);

    return Container(
      color: AppColors.darkSurface.withOpacity(0.55),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.hPadding(context),
        vertical: 18,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: InitialsLogo(
              fullName: fullName,
              fontSize: isMobile ? 15 : 19,
            ),
          ),
          if (!isMobile)
            Row(
              children: items
                  .map((item) => _NavButton(
                        label: item.label,
                        onTap: () => onNavTap(item.sectionKey),
                      ))
                  .toList(),
            )
          else
            Builder(
              builder: (ctx) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                onPressed: () => Scaffold.of(ctx).openEndDrawer(),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavButton({required this.label, required this.onTap});

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      cursor: SystemMouseCursors.click,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Text(
            widget.label.toUpperCase(),
            style: TextStyle(
              color: hover ? AppColors.accent : Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
              letterSpacing: 1.0,
            ),
          ),
        ),
      ),
    );
  }
}

/// Drawer shown on mobile / tablet when the hamburger icon is tapped.
class NavDrawer extends StatelessWidget {
  final List<NavItem> items;
  final void Function(GlobalKey key) onNavTap;

  const NavDrawer({super.key, required this.items, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.backgroundAlt,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                'MENU',
                style: TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const Divider(color: AppColors.divider),
            ...items.map(
              (item) => ListTile(
                title: Text(
                  item.label,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  onNavTap(item.sectionKey);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
