import 'package:flutter/material.dart';
import '../../core/navigation/nav_destination.dart';
import '../../widgets/navigation/base_destination_placeholder.dart';

/// Phase 3 AnalyticsScreen Placeholder.
/// The Market Price Trends & Analytics screen will be built in Phase 8.
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseDestinationPlaceholder(
      destination: NavDestination.analytics,
      nextPhase: 'Phase 8 (Price Trends & Analytics)',
    );
  }
}
