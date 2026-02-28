# Interactive Portfolio

A **premium, modern** Flutter portfolio app that showcases skills, projects, and
contact info — loaded from a local JSON data source with polished animations.

## Features

- **Sliver-based layout** — `CustomScrollView` + `SliverAppBar` with parallax/stretch
- **Section navigation** — pinned chip bar with scrollspy highlighting
- **Scroll-triggered skill animations** — progress bars animate only when visible (`visibility_detector`)
- **Staggered project cards** — `flutter_staggered_animations` for smooth list entrance
- **Hero transitions** — avatar full-screen viewer & project icon/name Hero
- **Micro-interactions** — `AnimatedContainer` hover/press scale on project cards
- **Custom page transitions** — fade + slide for project detail
- **Dark mode** — `ThemeMode.system` with Material 3 light/dark color schemes
- **Cached images** — `cached_network_image` with placeholder & error states
- **Typed models** — null-safe JSON parsing with `@immutable` data classes
- **Design tokens** — spacing, durations, curves, radii in a single constants file

## Screenshots

| Home (Light) | Skills | Projects | Detail |
|---|---|---|---|
| *placeholder* | *placeholder* | *placeholder* | *placeholder* |

## Getting Started

```bash
# Clone the repo
git clone https://github.com/wwwwwwmw/interactive_profile.git
cd interactive_portfolio

# Install dependencies
flutter pub get

# Run on Chrome / Windows / Android
flutter run
```

## Data Source

All data is loaded from `assets/data/portfolio.json`. Edit that file to
customise personal info, skills, and projects.

## Project Structure

```
lib/
├── main.dart                  # App entry, theme configuration
├── models/
│   └── portfolio_model.dart   # Typed data models (PersonalInfo, Skill, Project, Portfolio)
├── screens/
│   ├── home_screen.dart       # Sliver layout, scrollspy, section nav
│   └── project_detail_screen.dart
├── services/
│   └── portfolio_service.dart # JSON asset loader
├── utils/
│   ├── constants.dart         # Design tokens (spacing, durations, curves, radii)
│   └── helpers.dart           # Icon mapping, hex color parser
└── widgets/
    ├── header_section.dart    # Gradient header, cached avatar, Hero viewer
    ├── skills_section.dart    # Skills list wrapper
    ├── skill_progress_bar.dart # Visibility-triggered animated progress bar
    ├── projects_section.dart  # Staggered project list, custom page transition
    ├── project_card.dart      # Premium card with micro-interactions
    └── contact_section.dart   # Contact buttons, footer
```

## License

MIT
