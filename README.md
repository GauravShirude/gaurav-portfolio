# Director Portfolio — Flutter Web

A single-page, responsive Flutter Web portfolio site with a fixed top nav
(Home / About / Value Proposition / Business Plan / Why Director) that
smooth-scrolls to the matching section on the same page.

## Structure

```
lib/
  main.dart                        # App entry, scroll controller, nav wiring
  theme/
    app_colors.dart                # Palette (near-black + crimson accent)
    responsive.dart                # Breakpoints: mobile <700, tablet <1100, desktop >=1100
  widgets/
    nav_bar.dart                   # Fixed nav bar, mobile drawer, logo
    shared.dart                    # SectionWrapper, SectionHeading, cards, chips
  sections/
    home_section.dart              # Hero — matches the reference image
    about_section.dart             # Executive Summary, stats, responsibilities, strengths
    value_proposition_section.dart # "What I Bring" cards
    business_plan_section.dart     # 3/6/12-month roadmap + success metrics
    why_director_section.dart      # "Why Director" reasoning cards
    footer_section.dart            # Footer / contact
```

## Run it

1. Install the Flutter SDK (stable channel): https://docs.flutter.dev/get-started/install
2. From this folder:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```
3. Build for deployment:
   ```bash
   flutter build web
   ```
   The output lands in `build/web/` — deploy that folder to any static host
   (Firebase Hosting, Netlify, Vercel, GitHub Pages, S3, etc.).

## Customizing

- **Name / title**: change `kFullName` in `lib/main.dart`.
- **Hero photo**: the hero currently uses a dark gradient (no image
  dependency required so the project runs out of the box). To use a real
  photo like the reference image, drop it in `assets/images/`, add it to
  `pubspec.yaml` (already has the `assets/images/` folder registered), and
  wrap `HomeSection`'s `Stack` with a `DecorationImage` background.
- **Resume button**: `onResumeTap` in `HomeSection` (wired in `main.dart`) is
  a no-op placeholder — point it at a PDF using `url_launcher`
  (`launchUrl(Uri.parse('https://.../resume.pdf'))`), which is already listed
  as a dependency.
- **Business Plan 3/6-month detail**: only the 12-month metrics were fully
  specified in the source content; the 3-month and 6-month milestones in
  `business_plan_section.dart` are drafted to lead logically into the
  12-month goals — edit the `_milestones` list to match the exact plan.
- **Colors**: everything pulls from `AppColors` in `theme/app_colors.dart`,
  so retheming is a one-file change.

## Responsiveness

- **Desktop (≥1100px)**: full horizontal nav, 3-column card grids.
- **Tablet (700–1099px)**: full horizontal nav, 2-column card grids.
- **Mobile (<700px)**: hamburger menu opens a right-side drawer with the same
  nav items; all card grids collapse to a single column; hero and section
  typography scale down.
