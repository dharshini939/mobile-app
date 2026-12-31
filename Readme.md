# Weavora

**Weavora** is a modern Flutter mobile application celebrating Indian handloom textiles, regional culture, artisan collectives, and interactive weave design.

---

## Application Identity

| Field | Value |
| --- | --- |
| **Application Name** | Weavora |
| **Team No.** | 110 |
| **Package Name** | `weavora` |
| **Android Application ID / Namespace** | `com.weavora.app` |
| **Version** | `1.0.0+1` |
| **Primary Platform** | Flutter (Android / Cross-Platform Mobile) |
| **Repository** | `https://github.com/dharshini939/mobile-app.git` |

---

## End Users

- **Textile Collectors & Buyers:** Discover authentic GI-tagged handloom sarees, ikats, khadi, and shawls with loom-hour provenance.
- **Artisans & Weaver Collectives:** Showcase regional weaving clusters, active looms, craft specialties, and direct guild stories.
- **Fashion & Textile Designers:** Experiment with warp/weft structures, thread densities, and natural dye palettes in the **Weave Studio**.
- **Cultural Explorers & Learners:** Browse Indian heritage lineages, village traditions, festivals, regional recipes, pottery/handicrafts, historical monuments, and curated galleries.

---

## Key Features

- **Editorial Home & Branded Splash:** Animated woven indigo splash screen (`SplashScreen`) and `HomeScreen` introducing Weavora's mission, value pillars, and craft shortcuts.
- **Executive Dashboard:** Live KPI cards (`Handloom Pieces`, `Active Looms`, `Craft Hours`, `Avg Guild Rating`), collector activity, catalog distribution bars, and **API & Sync Status**.
- **Discover Marketplace & Provenance:** Featured hero carousel, live search, category filter chips, wishlist bookmarking, and `ProductDetailScreen` craft stories.
- **Artisans & Clusters Directory:** Verified weaver collectives with region filters, active loom counts, and guild story sheets.
- **Culture & Heritage Hub:** 7-tab cultural explorer (`Heritage`, `Villages`, `Festivals`, `Food`, `Crafts`, `Places`, `Gallery`) with live cross-category search, state filters, recipe sheets, and gallery lightbox.
- **Interactive Weave Studio:** Procedural `CustomPainter` (`WeavePatternPainter`) rendering `Plain Weave`, `Twill Weave`, `Satin Weave`, `Double Ikat`, and `Jacquard Motif` with thread density slider, natural dye palettes, and validated blueprint saving.
- **Authentication, Session & Profile:** Validated `RegistrationScreen`, secure `LoginScreen` (salted iterated SHA-256 + 5-attempt/60s lockout), session extension & confirmed logout, and `EditProfileScreen`.
- **Easy Navigation & Responsive UI:** 5+ tab `NavigationBar`, `WeavoraNavigationDrawer`, `QuickNavigationMenu`, Light/Dark Material 3 themes, and `ResponsiveLayout` (`360px` mobile to tablet).

---

## Technical Flow

```text
1. App Launch
   main.dart -> WeavoraApp (Light/Dark Material 3 Theme) -> SplashScreen -> AppShell

2. Navigation & State
   AppShell coordinates:
   ├── HomeScreen / DashboardScreen / DiscoverScreen / ArtisansScreen / CultureScreen / WeaveStudioScreen / ProfileScreen
   ├── WeavoraNavigationDrawer (1-tap section & category drawer)
   └── QuickNavigationMenu (modal bottom-sheet switcher)

3. Authentication & Session Lifecycle
   RegistrationScreen / LoginScreen -> AuthService
   ├── Random 16-byte salt + 1,000-iteration SHA-256 key derivation
   ├── Constant-time verification + 5-attempt / 60s lockout
   └── Expiring AuthSession (8h standard / 7d remember-me) + refreshSession() / logout()

4. Data, Persistence & API Sync
   AppDatabase (JSON file-backed storage)
   ├── Stores user accounts, saved product IDs, custom WeavePattern blueprints, and theme preference
   └── WeavoraApiRepository -> WeavoraApiClient (dart:io HttpClient)
       ├── Calls /health, /products, /artisans, /auth/sync
       └── Falls back seamlessly to MockWeavoraRepository when offline
```

---

## Project Structure

```text
lib/
├── main.dart                         # Application entry point
├── app/
│   ├── app.dart                      # Root MaterialApp & theme mode
│   ├── app_sections.dart             # Metadata for all app sections
│   └── routes.dart                   # Named routes (/home, /dashboard, /culture, /login, /register, etc.)
├── core/
│   ├── constants/app_constants.dart  # Brand, spacing, and craft constants
│   ├── services/
│   │   ├── app_database.dart         # Local JSON database
│   │   ├── auth_service.dart         # Salted hashing, lockout & session auth
│   │   └── weavora_api_client.dart   # HTTP/JSON API client
│   ├── theme/                        # AppColors & Material 3 AppTheme
│   └── utils/                        # AppFormatters & AppValidators
├── data/
│   ├── models/                       # Artisan, TextileProduct, WeavePattern, UserProfile, Culture models
│   └── repositories/                 # MockWeavoraRepository & WeavoraApiRepository
├── features/                         # Home, Dashboard, Discover, Artisans, Culture, Studio, Auth, Profile, Shell, Splash
└── shared/widgets/                   # WeavoraLogo, BrandBadge, WeavePatternPainter, NavigationDrawer, ResponsiveLayout
```

---

## Getting Started & Deployment

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

- **Automated APK Build (CI/CD):** `.github/workflows/build-apk.yml` runs `flutter analyze`, `flutter test`, and `flutter build apk --release` on every push to `main` and uploads `weavora-release-apk`.
