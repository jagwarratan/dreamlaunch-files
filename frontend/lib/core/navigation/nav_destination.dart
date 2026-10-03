import 'package:flutter/material.dart';

/// Navigation Destinations for MandiMitra Application Shell
enum NavDestination {
  home(
    label: 'Home',
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
    route: '/home',
    description: 'MandiMitra landing hub & market overview.',
  ),
  dashboard(
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    activeIcon: Icons.dashboard,
    route: '/dashboard',
    description: 'Farmer decision dashboard & quick price calculator.',
  ),
  markets(
    label: 'Markets',
    icon: Icons.storefront_outlined,
    activeIcon: Icons.storefront,
    route: '/markets',
    description: 'Market Explorer — Discover nearby APMC mandis.',
  ),
  compare(
    label: 'Compare',
    icon: Icons.compare_arrows_outlined,
    activeIcon: Icons.compare_arrows,
    route: '/compare',
    description: 'Side-by-side mandi price & net return comparison.',
  ),
  analytics(
    label: 'Analytics',
    icon: Icons.analytics_outlined,
    activeIcon: Icons.analytics,
    route: '/analytics',
    description: 'Historical price trends & market arrival analytics.',
  ),
  saved(
    label: 'Saved',
    icon: Icons.bookmark_outline,
    activeIcon: Icons.bookmark,
    route: '/saved',
    description: 'Bookmark your favorite crops & preferred mandis.',
  ),
  profile(
    label: 'Profile',
    icon: Icons.person_outline,
    activeIcon: Icons.person,
    route: '/profile',
    description: 'Farmer profile & application settings.',
  );

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String route;
  final String description;

  const NavDestination({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.route,
    required this.description,
  });

  /// Active primary destinations exposed across desktop, tablet, and mobile (5 core screens)
  static List<NavDestination> get primaryDestinations => [
        NavDestination.home,
        NavDestination.dashboard,
        NavDestination.markets,
        NavDestination.compare,
        NavDestination.profile,
      ];

  /// Destinations shown in mobile bottom navigation bar (primary 5)
  static List<NavDestination> get mobileDestinations => primaryDestinations;
}
