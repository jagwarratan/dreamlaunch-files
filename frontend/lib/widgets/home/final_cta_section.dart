import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// MandiMitra — Final CTA Section
class FinalCtaSection extends StatelessWidget {
  final VoidCallback onExploreTap;

  const FinalCtaSection({
    super.key,
    required this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl32),
      child: AppCard(
        backgroundColor: colorScheme.primaryContainer,
        borderColor: colorScheme.primary.withValues(alpha: 0.4),
        padding: const EdgeInsets.all(AppSpacing.xxl32),
        child: Column(
          children: [
            AppChip.verified(label: 'Smart Market Decision Support'),
            const SizedBox(height: AppSpacing.lg16),

            Text(
              'Ready to find the right market for your produce?',
              style: textTheme.headlineSmall?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm8),

            Text(
              'Compare prices, transport estimates and estimated returns in one place.',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl24),

            ElevatedButton.icon(
              onPressed: onExploreTap,
              icon: const Icon(Icons.explore, size: 20),
              label: const Text('Explore Markets'),
            ),

            const SizedBox(height: AppSpacing.lg16),
            Text(
              AppConstants.demoDisclaimer,
              style: textTheme.bodySmall?.copyWith(
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
