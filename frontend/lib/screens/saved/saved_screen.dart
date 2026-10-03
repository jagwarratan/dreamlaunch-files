import 'package:flutter/material.dart';
import '../../core/navigation/nav_destination.dart';
import '../../widgets/navigation/base_destination_placeholder.dart';

/// Phase 3 SavedScreen Placeholder.
/// Bookmarked crops & mandis feature will be built in Phase 9.
class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseDestinationPlaceholder(
      destination: NavDestination.saved,
      nextPhase: 'Phase 9 (Saved Mandis & Favorite Crops)',
    );
  }
}
