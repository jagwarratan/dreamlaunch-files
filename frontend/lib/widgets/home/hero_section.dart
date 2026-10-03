import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// MandiMitra — Home Hero Section
/// Product intro with brand headline, dual CTAs (Explore Markets & Compare Prices),
/// and a visual product preview decision card.
class HeroSection extends StatelessWidget {
  final VoidCallback onExploreTap;
  final VoidCallback onCompareTap;

  const HeroSection({
    super.key,
    required this.onExploreTap,
    required this.onCompareTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? AppSpacing.xxl32 : AppSpacing.lg16,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 5,
                  child: _HeroContent(
                    onExploreTap: onExploreTap,
                    onCompareTap: onCompareTap,
                  ),
                ),
                const SizedBox(width: AppSpacing.xxl32),
                Expanded(
                  flex: 4,
                  child: _HeroVisualCard(),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroContent(
                  onExploreTap: onExploreTap,
                  onCompareTap: onCompareTap,
                ),
                const SizedBox(height: AppSpacing.xxl32),
                _HeroVisualCard(),
              ],
            ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  final VoidCallback onExploreTap;
  final VoidCallback onCompareTap;

  const _HeroContent({
    required this.onExploreTap,
    required this.onCompareTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Prototype Disclosure Tag
        AppChip.verified(label: 'Prototype • Simulated Market Data'),

        const SizedBox(height: AppSpacing.lg16),

        // Core Headline
        Text(
          'Know the Market.\nSell Smarter.',
          style: (isDesktop
                  ? textTheme.displayMedium
                  : textTheme.headlineLarge)
              ?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),

        const SizedBox(height: AppSpacing.lg16),

        // Description
        Text(
          'Compare mandi prices, transport estimates, and estimated net returns before deciding where to sell.',
          style: textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),

        const SizedBox(height: AppSpacing.xl24),

        // Dual Primary CTAs
        Wrap(
          spacing: AppSpacing.md12,
          runSpacing: AppSpacing.md12,
          children: [
            ElevatedButton.icon(
              onPressed: onExploreTap,
              icon: const Icon(Icons.explore, size: 20),
              label: const Text('Explore Markets'),
            ),
            OutlinedButton.icon(
              onPressed: onCompareTap,
              icon: const Icon(Icons.compare_arrows, size: 18),
              label: const Text('Compare Prices'),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroVisualCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      borderColor: colorScheme.primary.withValues(alpha: 0.3),
      padding: const EdgeInsets.all(AppSpacing.xl24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: AppRadius.borderMD,
                ),
                child: Icon(Icons.grass, color: colorScheme.primary, size: 24),
              ),
              const SizedBox(width: AppSpacing.md12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wheat (Gehun) • 10 Qtl',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Decision Support Insight',
                      style: textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm8),
              AppChip.priceUp(label: '+3.2%'),
            ],
          ),
          const SizedBox(height: AppSpacing.lg16),
          const Divider(),
          const SizedBox(height: AppSpacing.lg16),

          // Details
          const _DetailRow(
            icon: Icons.storefront,
            label: 'Optimal Mandi',
            value: 'Dewas Main Mandi, MP',
          ),
          const SizedBox(height: AppSpacing.sm8),
          const _DetailRow(
            icon: Icons.currency_rupee,
            label: 'Modal Price',
            value: '₹2,540 / Qtl',
          ),
          const SizedBox(height: AppSpacing.sm8),
          const _DetailRow(
            icon: Icons.local_shipping_outlined,
            label: 'Transport Est. (38 km)',
            value: '− ₹760',
            valueColor: AppColors.warning,
          ),

          const SizedBox(height: AppSpacing.lg16),

          // Net Return Result Container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: AppRadius.borderMD,
              border: Border.all(color: colorScheme.primary.withValues(alpha: 0.4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ESTIMATED NET RETURN',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '₹24,640',
                        style: textTheme.headlineSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.check_circle, color: colorScheme.primary, size: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.sm8),
        Expanded(
          child: Text(
            label,
            style: textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: AppSpacing.sm8),
        Text(
          value,
          style: textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
