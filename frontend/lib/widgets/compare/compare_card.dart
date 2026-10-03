import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_chip.dart';

/// Individual market comparison card.
class CompareCard extends StatelessWidget {
  final MarketExplorerItem item;
  final bool isHighestReturn;
  final VoidCallback onRemove;

  const CompareCard({
    super.key,
    required this.item,
    required this.isHighestReturn,
    required this.onRemove,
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
      borderColor: isHighestReturn
          ? (isDark ? AppColors.darkPrimary : AppColors.primary)
          : null,
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Bar: Mandi Name, District & Remove Action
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
                      '${mandi.district}, ${mandi.state}',
                      style: textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded, size: 18),
                onPressed: onRemove,
                tooltip: 'Remove from comparison',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
              ),
            ],
          ),

          if (isHighestReturn) ...[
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
                    Icons.star_rounded,
                    size: 14,
                    color: isDark ? AppColors.darkPrimary : AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Highest Net Return in Selection',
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

          // Comparison Metrics Rows
          _rowMetric('Crop', '${item.cropName} ${item.cropEmoji}', isDark, textTheme),
          _rowMetric('Modal Price', '₹${price.modalPrice.toStringAsFixed(0)} / Qtl', isDark, textTheme, isBold: true),
          _rowMetric('Distance', '${mandi.distanceKm.toStringAsFixed(0)} km', isDark, textTheme),
          _rowMetric('Est. Transport', '₹${estimate.transportCost.toStringAsFixed(0)}', isDark, textTheme),
          _rowMetric('Quantity Context', '10 Qtl', isDark, textTheme),
          _rowMetric('Gross Return', '₹${estimate.grossReturn.toStringAsFixed(0)}', isDark, textTheme),

          const SizedBox(height: AppSpacing.md12),

          // ESTIMATED NET RETURN Highlight Container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: isHighestReturn
                  ? (isDark
                      ? AppColors.darkPrimaryContainer
                      : AppColors.primaryContainer)
                  : (isDark
                      ? AppColors.darkSurfaceVariant
                      : AppColors.surfaceVariant),
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
              border: Border.all(
                color: isHighestReturn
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
                      Text(
                        'Gross − Transport',
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 10,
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
        ],
      ),
    );
  }

  Widget _rowMetric(
    String label,
    String value,
    bool isDark,
    TextTheme textTheme, {
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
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
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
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
}
