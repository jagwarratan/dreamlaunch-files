import 'package:flutter/material.dart';
import '../../core/navigation/nav_destination.dart';

/// MandiMitra — Mobile Bottom Navigation Bar
/// Theme-aware navigation bar for compact touch displays.
class AppBottomNav extends StatelessWidget {
  final NavDestination currentDestination;
  final ValueChanged<NavDestination> onDestinationSelected;

  const AppBottomNav({
    super.key,
    required this.currentDestination,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final destinations = NavDestination.mobileDestinations;
    final currentIndex = destinations.contains(currentDestination)
        ? destinations.indexOf(currentDestination)
        : 0;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(color: colorScheme.outline, width: 1),
        ),
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          onDestinationSelected(destinations[index]);
        },
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
        destinations: destinations.map((dest) {
          return NavigationDestination(
            icon: Icon(dest.icon, color: colorScheme.onSurfaceVariant),
            selectedIcon: Icon(dest.activeIcon, color: colorScheme.primary),
            label: dest.label,
          );
        }).toList(),
      ),
    );
  }
}
