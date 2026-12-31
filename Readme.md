# Weavora

**Weavora** is a Flutter mobile application for discovering authentic handloom textiles, connecting with fashion and craft artisans, and designing weave patterns in an interactive studio.

## Phase 23 — Comprehensive Testing

- **Unit & Integration Suites ([widget_test.dart](test/widget_test.dart), [features_navigation_test.dart](test/features_navigation_test.dart)):** Tests all named routes (`AppRoutes`), buttons, forms (`RegistrationScreen`, `LoginScreen`, `EditProfileScreen`, `WeaveStudioScreen` blueprint dialog), navigation menus (`NavigationBar`, `WeavoraNavigationDrawer`, `QuickNavigationMenu`), `AppDatabase` persistence, `AuthService` lockout/sessions, `WeavoraApiClient`, and responsive `360×640` mobile rendering.

## Phase 22 — Responsive Mobile-Friendly Design

- **Responsive Layout ([responsive_layout.dart](lib/shared/widgets/responsive_layout.dart)):** Breakpoint helpers (`isCompact < 380px`, `isTablet >= 600px`, `gridColumns`) and `ResponsiveConstrainedBody` (`maxWidth: 720px`) applied across `AppShell`, `DashboardScreen` KPI grids, and `CultureScreen` gallery grids.

## Phase 21 — Form Validation & Clear Error Messages

- **Centralized Validators ([validators.dart](lib/core/utils/validators.dart)):** Provides `validateRequiredText`, `validateFullName`, `validateEmail`, `validatePhone`, `validateLoginPassword`, `validatePassword`, and `validateConfirmPassword` with clear, actionable inline messages.
- **Validated Forms ([weave_studio_screen.dart](lib/features/studio/weave_studio_screen.dart), [login_screen.dart](lib/features/auth/login_screen.dart), [registration_screen.dart](lib/features/auth/registration_screen.dart), [edit_profile_screen.dart](lib/features/profile/edit_profile_screen.dart)):** Enforces live `AutovalidateMode.onUserInteraction` across Studio blueprint saving, Sign In, Registration, and User Details editing.

## Phase 20 — API Integration

- **REST API Client ([weavora_api_client.dart](lib/core/services/weavora_api_client.dart)):** Lightweight `dart:io` `HttpClient` wrapper with JSON parsing, configurable timeouts, and typed `ApiResponse<T>` / `ApiException` handling.
- **API Repository & Sync ([weavora_api_repository.dart](lib/data/repositories/weavora_api_repository.dart), [dashboard_screen.dart](lib/features/dashboard/dashboard_screen.dart)):** Connects `/health`, `/products`, `/artisans`, and `/auth/sync` with automatic offline fallback to `MockWeavoraRepository` and a live **API & Sync Status** card on the Dashboard.

## Phase 19 — Local Database & Persistence

- **App Database ([app_database.dart](lib/core/services/app_database.dart)):** JSON-backed local database storing and managing user accounts (`StoredAccountRecord`), saved textile IDs, custom `WeavePattern` studio blueprints, and theme preferences.
- **Model Serialization ([user_profile.dart](lib/data/models/user_profile.dart), [weave_pattern.dart](lib/data/models/weave_pattern.dart)):** Added `toJson()` / `fromJson()` and wired `AppDatabase` into `AuthService` and `AppShell`.

## Phase 18 — Cultural Heritage Gallery

- **Gallery Model & Data ([gallery_item.dart](lib/data/models/gallery_item.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Curates 6 visual heritage cards (`Temple Border Korvai`, `Pochampally Diamond Ikat`, `Jaipur Cobalt Glaze`, `Vittala Stone Chariot`, `Kullu Kinnauri Bands`, `Rani ki Vav Geometry`).
- **2-Column Gallery & Lightbox ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds the **Gallery** tab with a responsive 2-column grid, search & state filtering, and a full-preview lightbox dialog.

## Phase 17 — Cultural Information Search

- **Live Cultural Search ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds a search bar with instant filtering and clear action across all 6 cultural tabs (`Heritage`, `Villages`, `Festivals`, `Food`, `Crafts`, `Places`), matching names, regions, states, techniques, and descriptions alongside state chips.

## Phase 16 — Historical Places & Monuments

- **Historical Place Model & Data ([historical_place.dart](lib/data/models/historical_place.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Highlights iconic Indian heritage monuments (`Brihadeeswarar Temple`, `Hampi Group of Monuments`, `Rani ki Vav Stepwell`, `Amer Fort & Sheesh Mahal`) with era, architecture style, and UNESCO status.
- **Culture Places Tab ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds the **Places** segment alongside **Heritage**, **Villages**, **Festivals**, **Food**, and **Crafts** with state filtering and monument detail sheets.

## Phase 15 — Arts, Pottery & Handicrafts

- **Artisan Craft Model & Data ([artisan_craft.dart](lib/data/models/artisan_craft.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Showcases regional pottery, woodcraft, and handicrafts (`Jaipur Blue Pottery`, `Molela Terracotta Plaques`, `Channapatna Lacquerware`, `Kondapalli Wooden Toys`) with materials and techniques.
- **Culture Crafts Tab ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds the **Crafts** segment alongside **Heritage**, **Villages**, **Festivals**, and **Food** with state filtering and craft detail sheets.

## Phase 14 — Regional Food & Traditional Recipes

- **Food & Recipe Model ([traditional_food.dart](lib/data/models/traditional_food.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Documents regional dishes (`Sakkarai Pongal`, `Sarvapindi`, `Siddu`, `Banarasi Tamatar Chaat`) with prep time, ingredients, and step-by-step traditional preparation.
- **Culture Food Tab ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds the **Food** segment alongside **Heritage**, **Villages**, and **Festivals** with state filtering and a scrollable recipe detail sheet.

## Phase 13 — Traditional Festivals & Celebrations

- **Festival Model & Data ([festival_celebration.dart](lib/data/models/festival_celebration.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Showcases regional Indian celebrations (`Pongal & Loom Puja`, `Bathukamma Floral Festival`, `Kullu Dussehra Fair`, `Dev Deepawali on the Ghats`) with seasonality and handloom highlights.
- **Culture 3-Tab Switcher ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Segmented view across **Heritage**, **Villages**, and **Festivals** with state filtering and celebration detail sheets.

## Phase 12 — Village Traditions & Lifestyle

- **Village Traditions Model & Data ([village_tradition.dart](lib/data/models/village_tradition.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Captures rural weaving rhythms and community practices (`Dawn Pit-Loom Courtyard Weaving`, `Fermented Natural Indigo Vatting`, `Street-Side Warp Sizing`, `Harvest Loom Blessing & Pongal`).
- **Culture & Village Switcher ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** Adds a `SegmentedButton` toggling between **Heritage Lineages** and **Village Traditions** with state filtering and interactive practice detail sheets.

## Phase 11 — Indian Culture & Heritage

- **Heritage Model & Data ([heritage_tradition.dart](lib/data/models/heritage_tradition.dart), [mock_weavora_repository.dart](lib/data/repositories/mock_weavora_repository.dart)):** Documents GI-tagged Indian weaving lineages (`Kanchipuram Korvai Silk`, `Pochampally Double Ikat`, `Banarasi Kadwa Brocade`, `Kullu Kinnauri Shawls`) with era, technique, and cultural significance.
- **Culture Screen ([culture_screen.dart](lib/features/culture/culture_screen.dart)):** State filter chips, procedural weave headers, GI-tagged badges, and interactive detail sheets (`/culture`) wired into `WeavoraSection`, `NavigationBar`, `WeavoraNavigationDrawer`, and `QuickNavigationMenu`.

## Phase 10 — App Dashboard

- **Executive Dashboard ([dashboard_screen.dart](lib/features/dashboard/dashboard_screen.dart)):** Displays live KPI cards (`Handloom Pieces`, `Active Looms`, `Craft Hours`, `Avg Guild Rating`), collector activity (`Saved Pieces`, `Studio Drafts`), craft catalog distribution bars, and the top featured heirloom, integrated into `WeavoraSection`, `/dashboard`, `NavigationBar`, `WeavoraNavigationDrawer`, and `QuickNavigationMenu`.

## Phase 9 — User Profile View & Edit

- **User Details Page ([edit_profile_screen.dart](lib/features/profile/edit_profile_screen.dart)):** Dedicated view/edit page for signed-in members displaying full name, email, phone, role, and preferred craft with validated inline editing.
- **Credential-Safe Profile Updates ([auth_service.dart](lib/core/services/auth_service.dart)):** `updateProfile` updates member details and active session state while preserving salted password hashes.

## Phase 8 — Logout & Session Management

- **Session Lifecycle ([auth_service.dart](lib/core/services/auth_service.dart)):** Tracks `isSessionActive`, `remainingSessionTime`, automatic expiry enforcement, and `refreshSession()` to extend active sessions.
- **Confirmed Logout & Session Card ([profile_screen.dart](lib/features/profile/profile_screen.dart), [app_shell.dart](lib/features/shell/app_shell.dart)):** Displays live session duration, an **Extend Session** action, and a confirmation dialog before signing out from Profile, Drawer, or Quick Navigation.

## Phase 7 — Secure User Login

- **Auth Service ([auth_service.dart](lib/core/services/auth_service.dart)):** Salted iterated SHA-256 credential derivation (`Random.secure()` 16-byte salt), constant-time verification, 5-attempt / 60-second brute-force lockout, and expiring sessions (`8h` standard / `7d` keep-signed-in).
- **Login Screen ([login_screen.dart](lib/features/auth/login_screen.dart)):** Validated email/password login, password visibility toggle, lockout/error banner, remember-me checkbox, demo collector quick-fill, and sign-out integration across `ProfileScreen`, `WeavoraNavigationDrawer`, and `QuickNavigationMenu` (`/login`).

## Phase 6 — User Registration & Validation

- **Account Model & Validators ([user_profile.dart](lib/data/models/user_profile.dart), [validators.dart](lib/core/utils/validators.dart)):** Validates full name, email format, 10–13 digit phone numbers, strong passwords (8+ chars, uppercase, lowercase, digit) with live strength meter, and password confirmation.
- **Registration Screen ([registration_screen.dart](lib/features/auth/registration_screen.dart)):** Role selector (`Collector`, `Artisan`, `Designer`), craft preference dropdown, visibility toggles, terms checkbox validation, and live profile sync across `ProfileScreen` and `WeavoraNavigationDrawer` (`/register`).

## Phase 5 — Easy Navigation Menus

- **Section Registry ([app_sections.dart](lib/app/app_sections.dart)):** Centralized `WeavoraSection` definitions syncing icons, labels, subtitles, and named routes (`/home`, `/discover`, `/artisans`, `/studio`, `/profile`).
- **Global Navigation Drawer ([weavora_navigation_drawer.dart](lib/shared/widgets/weavora_navigation_drawer.dart)):** Accessible from every screen's menu button with all 5 sections, direct craft category chips, saved/draft counters, and theme toggle.
- **Quick Navigation Menu ([quick_navigation_menu.dart](lib/shared/widgets/quick_navigation_menu.dart)):** 1-tap bottom-sheet switcher (`Icons.apps_rounded`) in every `AppBar` alongside the persistent 5-tab `NavigationBar`.

## Phase 4 — App Logo & Icon

- **Unique App Icon (`assets/icons/app_icon.png`):** Interwoven geometric "W" ribbon mark in terracotta, saffron gold, and warm ivory on midnight indigo (`1024×1024`), also generated across all Android `mipmap-*` launcher densities (`mdpi` through `xxxhdpi`).
- **Brand Emblem (`assets/images/splash_logo.png`):** Saffron-gold diamond loom-shuttle frame enclosing the interwoven "W" monogram, integrated via [weavora_logo.dart](lib/shared/widgets/weavora_logo.dart) in `SplashScreen` and `BrandBadge`.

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
│   ├── app_sections.dart         # Metadata for all 5 app sections
│   └── routes.dart               # Named routes & navigation setup
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # Brand, layout, and domain constants
│   ├── services/
│   │   ├── app_database.dart     # Local JSON database for user & app data
│   │   ├── auth_service.dart     # Salted hashing, lockout & session auth
│   │   └── weavora_api_client.dart # HTTP/JSON API client
│   ├── theme/
│   │   ├── app_colors.dart       # Handloom-inspired color palette
│   │   └── app_theme.dart        # Light & Dark Material 3 themes
│   └── utils/
│       ├── formatters.dart       # Currency and craft metric formatters
│       └── validators.dart       # Form field validation & password strength
├── data/
│   ├── models/
│   │   ├── artisan.dart          # Artisan profile model
│   │   ├── artisan_craft.dart    # Arts, pottery & handicrafts model
│   │   ├── festival_celebration.dart # Festivals & celebrations model
│   │   ├── gallery_item.dart     # Cultural heritage gallery model
│   │   ├── heritage_tradition.dart # Indian culture & heritage model
│   │   ├── historical_place.dart # Historical places & monuments model
│   │   ├── textile_product.dart  # Handloom product model
│   │   ├── traditional_food.dart # Regional food & recipes model
│   │   ├── user_profile.dart     # Registered member account model
│   │   ├── village_tradition.dart # Village lifestyle & practices model
│   │   └── weave_pattern.dart    # Weave studio pattern model
│   └── repositories/
│       └── mock_weavora_repository.dart
├── features/
│   ├── artisans/
│   │   └── artisans_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── registration_screen.dart
│   ├── dashboard/
│   │   └── dashboard_screen.dart
│   ├── culture/
│   │   └── culture_screen.dart
│   ├── home/
│   │   └── home_screen.dart      # Editorial Home landing page
│   ├── shell/
│   │   └── app_shell.dart        # 5-tab navigation shell
│   ├── discover/
│   │   └── discover_screen.dart
│   ├── studio/
│   │   └── weave_studio_screen.dart
│   ├── splash/
│   │   └── splash_screen.dart
│   └── profile/
│       ├── edit_profile_screen.dart
│       └── profile_screen.dart
└── shared/
    └── widgets/
        ├── brand_badge.dart
        ├── craft_stat_pill.dart
        ├── quick_navigation_menu.dart
        ├── responsive_layout.dart
        ├── section_header.dart
        ├── weave_pattern_painter.dart
        ├── weavora_logo.dart
        └── weavora_navigation_drawer.dart
```

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
