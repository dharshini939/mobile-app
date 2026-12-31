import 'package:flutter/material.dart';

import '../../app/app_sections.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_database.dart';
import '../../core/services/auth_service.dart';
import '../../data/models/weave_pattern.dart';
import '../../shared/widgets/quick_navigation_menu.dart';
import '../../shared/widgets/responsive_layout.dart';
import '../../shared/widgets/weavora_navigation_drawer.dart';
import '../artisans/artisans_screen.dart';
import '../auth/login_screen.dart';
import '../auth/registration_screen.dart';
import '../culture/culture_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../discover/discover_screen.dart';
import '../home/home_screen.dart';
import '../profile/edit_profile_screen.dart';
import '../profile/profile_screen.dart';
import '../studio/weave_studio_screen.dart';

/// Primary 5-tab navigation shell with a global Drawer, Quick Navigation Menu,
/// registration, and secure session-managed login.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.initialTabIndex = 0,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final int initialTabIndex;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final AppDatabase _database;
  late final AuthService _authService;

  late int _currentIndex;
  String _selectedCategory = AppConstants.craftCategories.first;

  @override
  void initState() {
    super.initState();
    _database = AppDatabase();
    _authService = AuthService(database: _database);
    _currentIndex = widget.initialTabIndex.clamp(
      0,
      WeavoraSection.values.length - 1,
    );
  }

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
  }

  void _toggleSavedProduct(String productId) {
    setState(() {
      _database.toggleSavedProduct(productId);
    });
  }

  void _saveBlueprint(WeavePattern blueprint) {
    setState(() {
      _database.addBlueprint(blueprint);
    });
  }

  void _openDiscoverWithCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _currentIndex = WeavoraSection.discover.tabIndex;
    });
  }

  void _openRegistration() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RegistrationScreen(
          initialProfile: _authService.currentSession?.profile,
          onRegistered: (profile, password) {
            _authService.registerUser(
              profile: profile,
              password: password,
            );
            setState(() {});
          },
        ),
      ),
    );
  }

  void _openLogin() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(
          authService: _authService,
          onAuthenticated: (_) => setState(() {}),
          onNavigateToRegister: _openRegistration,
        ),
      ),
    );
  }

  void _openEditProfile() {
    final profile = _authService.currentSession?.profile;
    if (profile == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditProfileScreen(
          profile: profile,
          onSaveProfile: (updated) {
            _authService.updateProfile(updated);
            setState(() {});
          },
        ),
      ),
    );
  }

  void _refreshSession() {
    final refreshed = _authService.refreshSession();
    if (refreshed == null) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Session extended.')),
    );
  }

  Future<void> _confirmAndLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out of Weavora?'),
        content: const Text(
          'Your saved handloom collection and studio blueprints will remain ready for your next sign-in.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    _authService.logout();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Signed out securely.')),
    );
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  void _openQuickMenu() {
    showQuickNavigationMenu(
      context: context,
      currentIndex: _currentIndex,
      isSignedIn: _authService.currentSession != null,
      onSelectSection: _selectTab,
      onSelectCategory: _openDiscoverWithCategory,
      onOpenLogin: _openLogin,
      onOpenRegistration: _openRegistration,
      onLogout: _confirmAndLogout,
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = _authService.currentSession;
    final savedProductIds = _database.savedProductIds;
    final savedBlueprints = _database.savedBlueprints;

    final pages = <Widget>[
      HomeScreen(
        savedProductIds: savedProductIds,
        onToggleSaved: _toggleSavedProduct,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
        onExploreDiscover: () => _selectTab(WeavoraSection.discover.tabIndex),
        onSelectCategoryAndExplore: _openDiscoverWithCategory,
        onOpenArtisans: () => _selectTab(WeavoraSection.artisans.tabIndex),
        onOpenStudio: () => _selectTab(WeavoraSection.studio.tabIndex),
      ),
      DashboardScreen(
        session: session,
        savedProductIds: savedProductIds,
        savedBlueprints: savedBlueprints,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
        onOpenDiscover: () => _selectTab(WeavoraSection.discover.tabIndex),
        onOpenArtisans: () => _selectTab(WeavoraSection.artisans.tabIndex),
        onOpenStudio: () => _selectTab(WeavoraSection.studio.tabIndex),
        onOpenProfile: () => _selectTab(WeavoraSection.profile.tabIndex),
      ),
      DiscoverScreen(
        selectedCategory: _selectedCategory,
        onCategoryChanged: (category) =>
            setState(() => _selectedCategory = category),
        savedProductIds: savedProductIds,
        onToggleSaved: _toggleSavedProduct,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
        onOpenStudio: () => _selectTab(WeavoraSection.studio.tabIndex),
      ),
      ArtisansScreen(
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
      ),
      CultureScreen(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
        onExploreDiscover: () => _selectTab(WeavoraSection.discover.tabIndex),
      ),
      WeaveStudioScreen(
        savedBlueprintsCount: savedBlueprints.length,
        onSaveBlueprint: _saveBlueprint,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
      ),
      ProfileScreen(
        session: session,
        remainingSessionTime: _authService.remainingSessionTime,
        savedProductIds: savedProductIds,
        savedBlueprints: savedBlueprints,
        onRemoveSaved: _toggleSavedProduct,
        onOpenLogin: _openLogin,
        onOpenRegistration: _openRegistration,
        onOpenEditProfile: _openEditProfile,
        onRefreshSession: _refreshSession,
        onLogout: _confirmAndLogout,
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
        onOpenMenu: _openDrawer,
        onOpenQuickMenu: _openQuickMenu,
      ),
    ];

    return Scaffold(
      key: _scaffoldKey,
      drawer: WeavoraNavigationDrawer(
        currentIndex: _currentIndex,
        savedCount: savedProductIds.length,
        blueprintsCount: savedBlueprints.length,
        isDarkMode: widget.isDarkMode,
        registeredUserName: session?.profile.fullName,
        onSelectSection: _selectTab,
        onSelectCategory: _openDiscoverWithCategory,
        onOpenLogin: _openLogin,
        onOpenRegistration: _openRegistration,
        onLogout: _confirmAndLogout,
        onToggleTheme: widget.onToggleTheme,
      ),
      body: ResponsiveConstrainedBody(
        child: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _selectTab,
        destinations: WeavoraSection.values.map((section) {
          final isProfile = section == WeavoraSection.profile;
          final badgeCount = savedProductIds.length;
          return NavigationDestination(
            icon: isProfile
                ? Badge(
                    isLabelVisible: badgeCount > 0,
                    label: Text('$badgeCount'),
                    child: Icon(section.icon),
                  )
                : Icon(section.icon),
            selectedIcon: isProfile
                ? Badge(
                    isLabelVisible: badgeCount > 0,
                    label: Text('$badgeCount'),
                    child: Icon(section.selectedIcon),
                  )
                : Icon(section.selectedIcon),
            label: section.label,
          );
        }).toList(),
      ),
    );
  }
}
