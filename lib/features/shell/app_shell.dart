import 'package:flutter/material.dart';

import '../../data/models/weave_pattern.dart';
import '../artisans/artisans_screen.dart';
import '../discover/discover_screen.dart';
import '../profile/profile_screen.dart';
import '../studio/weave_studio_screen.dart';

/// Primary 4-tab navigation shell coordinating saved creations, studio drafts,
/// and theme state across Weavora screens.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  final Set<String> _savedProductIds = <String>{'prd-01'};
  final List<WeavePattern> _savedBlueprints = <WeavePattern>[];

  void _toggleSavedProduct(String productId) {
    setState(() {
      if (!_savedProductIds.add(productId)) {
        _savedProductIds.remove(productId);
      }
    });
  }

  void _saveBlueprint(WeavePattern blueprint) {
    setState(() {
      _savedBlueprints.insert(0, blueprint);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DiscoverScreen(
        savedProductIds: _savedProductIds,
        onToggleSaved: _toggleSavedProduct,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenStudio: () => setState(() => _currentIndex = 2),
      ),
      const ArtisansScreen(),
      WeaveStudioScreen(
        savedBlueprintsCount: _savedBlueprints.length,
        onSaveBlueprint: _saveBlueprint,
      ),
      ProfileScreen(
        savedProductIds: _savedProductIds,
        savedBlueprints: _savedBlueprints,
        onRemoveSaved: _toggleSavedProduct,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: <NavigationDestination>[
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          const NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: 'Artisans',
          ),
          const NavigationDestination(
            icon: Icon(Icons.grid_on_outlined),
            selectedIcon: Icon(Icons.grid_on),
            label: 'Weave Studio',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _savedProductIds.isNotEmpty,
              label: Text('${_savedProductIds.length}'),
              child: const Icon(Icons.person_outline),
            ),
            selectedIcon: Badge(
              isLabelVisible: _savedProductIds.isNotEmpty,
              label: Text('${_savedProductIds.length}'),
              child: const Icon(Icons.person),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
