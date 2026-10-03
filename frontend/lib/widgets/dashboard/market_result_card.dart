import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../models/mandi.dart';
import '../../models/market_price.dart';
import '../../models/transport_estimate.dart';
import '../../screens/markets/mandi_details_screen.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_chip.dart';

/// Representation of a single mandi result for the dashboard search.
class MandiSearchResult {
  final Mandi mandi;
  final MarketPrice price;
  final TransportEstimate estimate;
  final bool isBestReturn;

  const MandiSearchResult({
    required this.mandi,
    required this.price,
    required this.estimate,
    this.isBestReturn = false,
  });
}

/// Polished responsive card displaying a single Mandi search result.
/// Highlights "Estimated Net Return" as the primary metric.
class MarketResultCard extends StatelessWidget {
  final MandiSearchResult result;
  final VoidCallback? onViewDetails;

  const MarketResultCard({
    super.key,
    required this.result,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final estimate = result.estimate;
    final price = result.price;
    final mandi = result.mandi;

    return AppCard(
      borderColor: result.isBestReturn
          ? (isDark ? AppColors.darkPrimary : AppColors.primary)
          : null,
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Bar: Mandi Name & Best Return Badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            mandi.name,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs4),
                        _buildTrendChip(price.percentChange),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${mandi.district}, ${mandi.state} • ${mandi.openingTime} - ${mandi.closingTime}',
                      style: textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (result.isBestReturn)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm8,
                    vertical: AppSpacing.xs4,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkPrimaryContainer
                        : AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? AppColors.darkPrimary : AppColors.primary,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.stars_rounded,
                        size: 14,
                        color: isDark
                            ? AppColors.darkPrimary
                            : AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Best Net Return',
                        style: textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.darkPrimary
                              : AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),

          // Middle: Price, Distance, Transport metrics
          Wrap(
            spacing: AppSpacing.md12,
            runSpacing: AppSpacing.sm8,
            alignment: WrapAlignment.spaceBetween,
            children: [
              _buildMetricItem(
                context,
                label: 'Mandi Price',
                value: '₹${price.modalPrice.toStringAsFixed(0)} / Qtl',
                icon: Icons.sell_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _buildMetricItem(
                context,
                label: 'Distance',
                value: '${mandi.distanceKm.toStringAsFixed(0)} km',
                icon: Icons.near_me_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _buildMetricItem(
                context,
                label: 'Est. Transport',
                value: '₹${estimate.transportCost.toStringAsFixed(0)}',
                icon: Icons.local_shipping_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _buildMetricItem(
                context,
                label: 'Gross Return',
                value: '₹${estimate.grossReturn.toStringAsFixed(0)}',
                icon: Icons.account_balance_wallet_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),

          // Bottom Highlight Box: Estimated Net Return
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: result.isBestReturn
                  ? (isDark
                      ? AppColors.darkPrimaryContainer
                      : AppColors.primaryContainer)
                  : (isDark
                      ? AppColors.darkSurfaceVariant
                      : AppColors.surfaceVariant),
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
              border: Border.all(
                color: result.isBestReturn
                    ? (isDark
                        ? AppColors.darkPrimary.withValues(alpha: 0.5)
                        : AppColors.primary.withValues(alpha: 0.5))
                    : (isDark ? AppColors.darkBorder : AppColors.border),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.savings_rounded,
                            size: 18,
                            color: isDark
                                ? AppColors.darkPrimary
                                : AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.xs4),
                          Text(
                            'ESTIMATED NET RETURN',
                            style: textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                              color: isDark
                                  ? AppColors.darkPrimary
                                  : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Gross (₹${estimate.grossReturn.toStringAsFixed(0)}) − Transport (₹${estimate.transportCost.toStringAsFixed(0)})',
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextMuted
                              : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '₹${estimate.netReturn.toStringAsFixed(0)}',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: isDark
                        ? AppColors.darkPrimary
                        : AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm8),

          // Action bar
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: onViewDetails ?? () => _navigateToDetails(context),
                icon: const Icon(Icons.info_outline, size: 16),
                label: const Text('View Details'),
                style: TextButton.styleFrom(
                  foregroundColor: isDark
                      ? AppColors.darkPrimary
                      : AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm8,
                    vertical: AppSpacing.xs4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
    required bool isDark,
    required TextTheme textTheme,
  }) {
    return SizedBox(
      width: 115,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
          ),
          const SizedBox(width: AppSpacing.xs4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                    color: isDark
                        ? AppColors.darkTextMuted
                        : AppColors.textMuted,
                  ),
                ),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendChip(double percentChange) {
    if (percentChange > 0) {
      return AppChip.priceUp(
        label: '+${percentChange.toStringAsFixed(1)}%',
      );
    } else if (percentChange < 0) {
      return AppChip.priceDown(
        label: '${percentChange.toStringAsFixed(1)}%',
      );
    } else {
      return const AppChip(
        label: 'Stable',
        style: AppChipStyle.neutral,
        compact: true,
      );
    }
  }

  void _navigateToDetails(BuildContext context) {
    final item = MarketExplorerItem(
      mandi: result.mandi,
      price: result.price,
      cropName: 'Wheat',
      cropEmoji: '🌾',
      estimate: result.estimate,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          body: MandiDetailsScreen(item: item),
        ),
      ),
    );
  }
}
