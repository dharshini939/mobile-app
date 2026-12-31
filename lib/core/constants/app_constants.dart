/// Brand, spacing, and domain-wide constants for the Weavora application.
abstract final class AppConstants {
  static const String appName = 'Weavora';
  static const String appTagline = 'Handwoven Craft & Artisan Studio';
  static const String appVersion = '1.0.0';

  static const Duration splashDuration = Duration(milliseconds: 1400);

  static const List<String> craftCategories = <String>[
    'All Crafts',
    'Handloom Sarees',
    'Ikat & Patola',
    'Khadi & Linen',
    'Artisan Shawls',
    'Home Textiles',
  ];

  static const List<String> weaveStructures = <String>[
    'Plain Weave',
    'Twill Weave',
    'Satin Weave',
    'Jacquard Motif',
    'Double Ikat',
  ];
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 24;
  static const double pill = 999;
}
