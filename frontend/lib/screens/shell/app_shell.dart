import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/navigation/nav_destination.dart';
import '../../widgets/navigation/app_sidebar.dart';
import '../../widgets/navigation/app_bottom_nav.dart';
import '../../widgets/navigation/app_header.dart';
import '../home/home_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../markets/markets_screen.dart';
import '../compare/compare_screen.dart';
import '../analytics/analytics_screen.dart';
import '../saved/saved_screen.dart';
import '../profile/profile_screen.dart';

/// MandiMitra — Application Shell
/// Responsive layout shell adapting seamlessly to Desktop, Tablet, and Mobile.
class AppShell extends StatefulWidget {
  final ValueNotifier<ThemeMode> themeModeNotifier;

  const AppShell({
    super.key,
    required this.themeModeNotifier,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  NavDestination _currentDestination = NavDestination.home;

  List<Widget> get _screens => [
        HomeScreen(onNavigateToDestination: _onDestinationSelected),
        const DashboardScreen(),
        const MarketsScreen(),
        const CompareScreen(),
        const AnalyticsScreen(),
        const SavedScreen(),
        const ProfileScreen(),
      ];

  void _onDestinationSelected(NavDestination destination) {
    setState(() {
      _currentDestination = destination;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final selectedIndex = NavDestination.values.indexOf(_currentDestination);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Row(
        children: [
          // ── Left Sidebar on Desktop / Web ────────────────────────────────
          if (isDesktop)
            AppSidebar(
              currentDestination: _currentDestination,
              onDestinationSelected: _onDestinationSelected,
            ),

          // ── Main App Content ─────────────────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top Header Bar with Theme Switcher
                AppHeader(
                  currentDestination: _currentDestination,
                  themeModeNotifier: widget.themeModeNotifier,
                ),

                // Preserves tab screen state with IndexedStack
                Expanded(
                  child: IndexedStack(
                    index: selectedIndex,
                    children: _screens,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // ── Bottom Navigation Bar on Mobile / Compact screens ─────────
      bottomNavigationBar: !isDesktop
          ? AppBottomNav(
              currentDestination: _currentDestination,
              onDestinationSelected: _onDestinationSelected,
            )
          : null,
    );
  }
}
