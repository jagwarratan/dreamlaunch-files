import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_chip.dart';

/// Reusable card component for Market Explorer listing items.
/// Highlights Estimated Net Return as the primary decision-support metric.
class MarketExplorerCard extends StatelessWidget {
  final MarketExplorerItem item;
  final bool isHighestReturnInResults;
  final VoidCallback? onViewDetails;

  const MarketExplorerCard({
    super.key,
    required this.item,
    this.isHighestReturnInResults = false,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    final mandi = item.mandi;
    final price = item.price;
    final estimate = item.estimate;

    return AppCard(
      borderColor: isHighestReturnInResults
          ? (isDark ? AppColors.darkPrimary : AppColors.primary)
          : null,
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Mandi Name & Crop Badge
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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm8,
                  vertical: AppSpacing.xs4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurfaceVariant
                      : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(item.cropEmoji, style: const TextStyle(fontSize: 14)),
                    const SizedBox(width: 4),
                    Text(
                      item.cropName,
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

          if (isHighestReturnInResults) ...[
            const SizedBox(height: AppSpacing.sm8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm8,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkPrimaryContainer
                    : AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    size: 14,
                    color: isDark ? AppColors.darkPrimary : AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Highest estimated return in current results',
                    style: textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.darkPrimary : AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: AppSpacing.md12),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),

          // Middle Grid Metrics
          Wrap(
            spacing: AppSpacing.md12,
            runSpacing: AppSpacing.sm8,
            alignment: WrapAlignment.spaceBetween,
            children: [
              _metricItem(
                label: 'Mandi Price',
                value: '₹${price.modalPrice.toStringAsFixed(0)} / Qtl',
                icon: Icons.sell_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _metricItem(
                label: 'Distance',
                value: '${mandi.distanceKm.toStringAsFixed(0)} km',
                icon: Icons.near_me_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _metricItem(
                label: 'Est. Transport',
                value: '₹${estimate.transportCost.toStringAsFixed(0)}',
                icon: Icons.local_shipping_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _metricItem(
                label: 'Gross Return',
                value: '₹${estimate.grossReturn.toStringAsFixed(0)}',
                icon: Icons.account_balance_wallet_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),

          // Primary Net Return Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: isHighestReturnInResults
                  ? (isDark
                      ? AppColors.darkPrimaryContainer
                      : AppColors.primaryContainer)
                  : (isDark
                      ? AppColors.darkSurfaceVariant
                      : AppColors.surfaceVariant),
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
              border: Border.all(
                color: isHighestReturnInResults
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
                            size: 16,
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
                        'Gross − Transport (Based on 10 Qtl)',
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

          // Action Button Row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: onViewDetails ?? () => _showPreviewDialog(context),
                icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                label: const Text('View Market'),
                style: TextButton.styleFrom(
                  foregroundColor: isDark
                      ? AppColors.darkPrimary
                      : AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metricItem({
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

  void _showPreviewDialog(BuildContext context) {
    final mandi = item.mandi;
    final price = item.price;
    final estimate = item.estimate;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.md12),
        ),
        title: Row(
          children: [
            Icon(
              Icons.storefront_rounded,
              color: isDark ? AppColors.darkPrimary : AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.sm8),
            Expanded(
              child: Text(
                mandi.name,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${mandi.district}, ${mandi.state}',
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs4),
            Text(
              'Crop: ${item.cropName} ${item.cropEmoji} • Hours: ${mandi.openingTime} - ${mandi.closingTime}',
              style: textTheme.bodySmall?.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            const Divider(),
            const SizedBox(height: AppSpacing.sm8),
            _dialogRow(context, 'Modal Price:', '₹${price.modalPrice.toStringAsFixed(0)} / Qtl', isDark),
            _dialogRow(context, 'Min - Max Price:', '₹${price.minPrice.toStringAsFixed(0)} - ₹${price.maxPrice.toStringAsFixed(0)}', isDark),
            _dialogRow(context, 'Distance:', '${mandi.distanceKm} km', isDark),
            _dialogRow(context, 'Est. Transport:', '₹${estimate.transportCost.toStringAsFixed(0)}', isDark),
            _dialogRow(context, 'Est. Gross Return:', '₹${estimate.grossReturn.toStringAsFixed(0)}', isDark),
            _dialogRow(context, 'Est. Net Return:', '₹${estimate.netReturn.toStringAsFixed(0)}', isDark, isHighlight: true),
            const SizedBox(height: AppSpacing.md12),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppSpacing.xs4),
              ),
              child: Text(
                'Note: Full Mandi Details & historical charts will be unlocked in Phase 7.',
                style: textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dialogRow(BuildContext context, String label, String value, bool isDark, {bool isHighlight = false}) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: textTheme.bodySmall?.copyWith(
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
              color: isHighlight
                  ? (isDark ? AppColors.darkPrimary : AppColors.primary)
                  : (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
