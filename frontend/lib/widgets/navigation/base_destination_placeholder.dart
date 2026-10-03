import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../../core/navigation/nav_destination.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// Base placeholder layout for MandiMitra navigation destinations.
/// Consistent theme-aware design system showcase card clearly marking future phase destinations.
class BaseDestinationPlaceholder extends StatelessWidget {
  final NavDestination destination;
  final String nextPhase;

  const BaseDestinationPlaceholder({
    super.key,
    required this.destination,
    required this.nextPhase,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Responsive.screenPadding(context)),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.lg16),
                
                // Destination Hero Card
                AppCard(
                  padding: const EdgeInsets.all(AppSpacing.xl24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.md12),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: AppRadius.borderMD,
                            ),
                            child: Icon(
                              destination.activeIcon,
                              size: isDesktop ? 36 : 28,
                              color: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.lg16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  destination.label,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs4),
                                Text(
                                  destination.description,
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl24),
                      const Divider(),
                      const SizedBox(height: AppSpacing.lg16),
                      Wrap(
                        spacing: AppSpacing.sm8,
                        runSpacing: AppSpacing.sm8,
                        children: [
                          AppChip.verified(label: 'Phase 3 Shell Ready'),
                          AppChip(
                            label: nextPhase,
                            style: AppChipStyle.accent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl24),

                // Implementation Note Card
                AppCard(
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  borderColor: colorScheme.outline,
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: colorScheme.primary, size: 24),
                      const SizedBox(width: AppSpacing.md12),
                      Expanded(
                        child: Text(
                          'This screen is currently a Phase 3 navigation placeholder. '
                          'Full features & interactive UI will be built in $nextPhase.',
                          style: textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
