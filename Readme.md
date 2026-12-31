# Weavora

**Weavora** is a Flutter mobile application for discovering authentic handloom textiles, connecting with fashion and craft artisans, and designing weave patterns in an interactive studio.

## Phase 3 — Home Page & Editorial Landing

- **Weavora Home Page (`HomeScreen`):** Primary landing screen introducing Weavora with a woven hero banner, mission statement, and quick-action CTAs (`Explore Handloom` and `Weave Studio`).
- **Value Pillars & Craft Quick-Jump:** Three core pillars (`Direct Looms`, `Weave Studio`, `Provenance`) plus horizontal craft category tiles that jump directly to a filtered `Discover` view.
- **Loom & Artisan Spotlights:** Featured weekly textile card, master weaver guild spotlight, and studio invitation banner inside a 5-tab shell (`Home`, `Discover`, `Artisans`, `Studio`, `Profile`).

## Phase 2 — Modern App Design & Interactive UI

- **Animated Brand Splash & Material 3 Dual Themes:** Custom indigo woven backdrop splash screen and live Light (Raw Linen) / Dark (Night Indigo) theme switching.
- **Custom Handloom Artwork (`WeavePatternPainter`):** Procedural `CustomPainter` rendering `Plain Weave`, `Twill Weave`, `Satin Weave`, `Double Ikat`, and `Jacquard Motif` textures from natural dye palettes.
- **Discover Marketplace & Product Provenance:** Featured hero `PageView` carousel, live search, category filter chips, wishlist toggling, and full `ProductDetailScreen` craft stories.
- **Artisans & Clusters Directory:** Region filter chips, verified cluster badges, active loom stats, and bottom-sheet guild stories.
- **Interactive Weave Studio:** Live loom canvas with structure chips, thread density slider, dye palette switcher, and blueprint saving reflected in the Studio Profile.

## Phase 1 — Project Setup & Organization

This phase establishes the clean, modular Flutter project structure, theme foundation, domain models, routing, and build configuration:

```text
lib/
├── main.dart                     # Application entry point
├── app/
│   ├── app.dart                  # Root MaterialApp configuration
│   └── routes.dart               # Named routes & navigation setup
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # Brand, layout, and domain constants
│   ├── theme/
│   │   ├── app_colors.dart       # Handloom-inspired color palette
│   │   └── app_theme.dart        # Light & Dark Material 3 themes
│   └── utils/
│       └── formatters.dart       # Currency and craft metric formatters
├── data/
│   ├── models/
│   │   ├── artisan.dart          # Artisan profile model
│   │   ├── textile_product.dart  # Handloom product model
│   │   └── weave_pattern.dart    # Weave studio pattern model
│   └── repositories/
│       └── mock_weavora_repository.dart
├── features/
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── home/
│   │   └── home_screen.dart      # Editorial Home landing page
│   ├── shell/
│   │   └── app_shell.dart        # 5-tab navigation shell
│   ├── discover/
│   │   └── discover_screen.dart
│   ├── artisans/
│   │   └── artisans_screen.dart
│   ├── studio/
│   │   └── weave_studio_screen.dart
│   └── profile/
│       └── profile_screen.dart
└── shared/
    └── widgets/
        └── brand_badge.dart
```

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
