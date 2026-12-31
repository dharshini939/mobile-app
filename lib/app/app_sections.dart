import 'package:flutter/material.dart';

/// Metadata describing all primary sections of the Weavora application.
enum WeavoraSection {
  home(
    tabIndex: 0,
    routeName: '/home',
    label: 'Home',
    subtitle: 'Weavora intro, pillars & spotlights',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
  ),
  dashboard(
    tabIndex: 1,
    routeName: '/dashboard',
    label: 'Dashboard',
    subtitle: 'Key craft, loom & activity metrics',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard_rounded,
  ),
  discover(
    tabIndex: 2,
    routeName: '/discover',
    label: 'Discover',
    subtitle: 'Search handloom textiles & sarees',
    icon: Icons.explore_outlined,
    selectedIcon: Icons.explore,
  ),
  artisans(
    tabIndex: 3,
    routeName: '/artisans',
    label: 'Artisans',
    subtitle: 'Verified weaver clusters & guilds',
    icon: Icons.groups_outlined,
    selectedIcon: Icons.groups,
  ),
  culture(
    tabIndex: 4,
    routeName: '/culture',
    label: 'Culture',
    subtitle: 'Indian handloom & heritage lineages',
    icon: Icons.temple_hindu_outlined,
    selectedIcon: Icons.temple_hindu_rounded,
  ),
  studio(
    tabIndex: 5,
    routeName: '/studio',
    label: 'Studio',
    subtitle: 'Design warp, weft & dye motifs',
    icon: Icons.grid_on_outlined,
    selectedIcon: Icons.grid_on,
  ),
  profile(
    tabIndex: 6,
    routeName: '/profile',
    label: 'Profile',
    subtitle: 'Saved pieces, blueprints & theme',
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
  );

  const WeavoraSection({
    required this.tabIndex,
    required this.routeName,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.selectedIcon,
  });

  final int tabIndex;
  final String routeName;
  final String label;
  final String subtitle;
  final IconData icon;
  final IconData selectedIcon;
}
