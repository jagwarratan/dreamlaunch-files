import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_chip.dart';

/// Phase 7 — Mandi Details Screen.
/// Displays detailed market overview, price breakdown, and net return calculation
/// for a selected mandi opportunity.
class MandiDetailsScreen extends StatelessWidget {
  final MarketExplorerItem item;
  final VoidCallback? onBack;

  const MandiDetailsScreen({
    super.key,
    required this.item,
    this.onBack,
  });

  void _handleBack(BuildContext context) {
    if (onBack != null) {
      onBack!();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(Responsive.screenPadding(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Navigation Bar & Header
          _buildHeaderBar(context, isDark, textTheme),
          const SizedBox(height: AppSpacing.lg16),

          // 2. Responsive Content Area
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 992;

              if (isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column: Identity, Price Info, Market Info
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeroCard(context, isDark, textTheme),
                          const SizedBox(height: AppSpacing.lg16),
                          _buildPriceInfoCard(context, isDark, textTheme),
                          const SizedBox(height: AppSpacing.lg16),
                          _buildMarketInfoCard(context, isDark, textTheme),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg16),

                    // Right Column: Overview Stats, Net Return Breakdown, Compare Action
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildEstimatedReturnCard(context, isDark, textTheme),
                          const SizedBox(height: AppSpacing.lg16),
                          _buildOverviewCard(context, isDark, textTheme),
                          const SizedBox(height: AppSpacing.lg16),
                          _buildCompareActionCard(context, isDark, textTheme),
                          const SizedBox(height: AppSpacing.md12),
                          _buildMapPlaceholderCard(context, isDark, textTheme),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeroCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildEstimatedReturnCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildOverviewCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildPriceInfoCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildMarketInfoCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildCompareActionCard(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.md12),
                    _buildMapPlaceholderCard(context, isDark, textTheme),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: AppSpacing.xxl32),
        ],
      ),
    );
  }

  Widget _buildHeaderBar(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md12),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurfaceVariant
            : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppSpacing.md12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm8,
            runSpacing: AppSpacing.xs4,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded, size: 20),
                    onPressed: () => _handleBack(context),
                    tooltip: 'Back to Market Explorer',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: AppSpacing.sm8),
                  Text(
                    'Mandi Details',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm8,
                  vertical: AppSpacing.xs4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.xs4),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.science_outlined,
                      size: 14,
                      color: isDark
                          ? AppColors.darkTextMuted
                          : AppColors.textMuted,
                    ),
                    const SizedBox(width: AppSpacing.xs4),
                    Text(
                      'Prototype • Simulated Market Data',
                      style: textTheme.labelSmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextMuted
                            : AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final mandi = item.mandi;
    final price = item.price;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm8),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkPrimaryContainer
                      : AppColors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.storefront_rounded,
                  size: 28,
                  color: isDark ? AppColors.darkPrimary : AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mandi.name,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${mandi.district}, ${mandi.state}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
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
          Wrap(
            spacing: AppSpacing.md12,
            runSpacing: AppSpacing.sm8,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(item.cropEmoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: AppSpacing.xs4),
                  Text(
                    'Crop: ${item.cropName}',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Modal Price: ',
                    style: textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    '₹${price.modalPrice.toStringAsFixed(0)} / Qtl',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs4),
                  _buildTrendChip(price.percentChange),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final mandi = item.mandi;
    final estimate = item.estimate;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.analytics_outlined,
                size: 20,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Market Overview',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm8),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),
          Wrap(
            spacing: AppSpacing.md12,
            runSpacing: AppSpacing.md12,
            children: [
              _overviewStatTile(
                context,
                label: 'Distance',
                value: '${mandi.distanceKm.toStringAsFixed(0)} km',
                subtext: 'From your location',
                icon: Icons.near_me_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _overviewStatTile(
                context,
                label: 'Est. Transport Cost',
                value: '₹${estimate.transportCost.toStringAsFixed(0)}',
                subtext: 'Rate: ₹20 / km',
                icon: Icons.local_shipping_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _overviewStatTile(
                context,
                label: 'Selected Quantity',
                value: '10 Qtl',
                subtext: 'Estimated for 10 Qtl',
                icon: Icons.scale_outlined,
                isDark: isDark,
                textTheme: textTheme,
              ),
              _overviewStatTile(
                context,
                label: 'Operating Hours',
                value: '${mandi.openingTime} - ${mandi.closingTime}',
                subtext: 'Standard APMC hours',
                icon: Icons.access_time_rounded,
                isDark: isDark,
                textTheme: textTheme,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstimatedReturnCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final estimate = item.estimate;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      borderColor: isDark ? AppColors.darkPrimary : AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.savings_rounded,
                size: 22,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Estimated Return Breakdown',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'Gross Return − Transport Cost = Estimated Net Return (for 10 Qtl)',
            style: textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.md12),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),
          _returnRow(
            'Gross Return (Modal Price × 10 Qtl)',
            '₹${estimate.grossReturn.toStringAsFixed(0)}',
            isDark,
            textTheme,
          ),
          const SizedBox(height: AppSpacing.xs4),
          _returnRow(
            'Transport Cost (Distance × ₹20/km)',
            '−₹${estimate.transportCost.toStringAsFixed(0)}',
            isDark,
            textTheme,
            isMinus: true,
          ),
          const SizedBox(height: AppSpacing.md12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkPrimaryContainer
                  : AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
              border: Border.all(
                color: isDark
                    ? AppColors.darkPrimary.withValues(alpha: 0.6)
                    : AppColors.primary.withValues(alpha: 0.6),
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
                        'Potential net revenue after transport',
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
        ],
      ),
    );
  }

  Widget _buildPriceInfoCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final price = item.price;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.sell_outlined,
                size: 20,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Price Information',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm8),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _priceColumn('Min Price', '₹${price.minPrice.toStringAsFixed(0)}', isDark, textTheme),
              _priceColumn('Modal Price', '₹${price.modalPrice.toStringAsFixed(0)}', isDark, textTheme, isBold: true),
              _priceColumn('Max Price', '₹${price.maxPrice.toStringAsFixed(0)}', isDark, textTheme),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 14,
                  color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                ),
                const SizedBox(width: AppSpacing.xs4),
                Expanded(
                  child: Text(
                    'Sample market price used for this prototype. Official live rates will be wired in future backend integration phases.',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                      color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketInfoCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final mandi = item.mandi;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Market Information',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm8),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.md12),
          _infoRow('Market Name', mandi.name, isDark, textTheme),
          _infoRow('District & State', '${mandi.district}, ${mandi.state}', isDark, textTheme),
          _infoRow('Operating Hours', '${mandi.openingTime} - ${mandi.closingTime}', isDark, textTheme),
          _infoRow('Crop Being Viewed', '${item.cropName} ${item.cropEmoji}', isDark, textTheme),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholderCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppSpacing.md12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.map_outlined,
            size: 20,
            color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
          ),
          const SizedBox(width: AppSpacing.sm8),
          Expanded(
            child: Text(
              'Interactive Map view & navigation route directions will be unlocked in Phase 9.',
              style: textTheme.bodySmall?.copyWith(
                color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompareActionCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${item.mandi.name} added to comparison queue. Full Mandi Comparison tool will be unlocked in Phase 8.',
              ),
              backgroundColor: isDark
                  ? AppColors.darkPrimaryContainer
                  : AppColors.primaryContainer,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: isDark ? AppColors.darkPrimary : AppColors.primary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.xs4),
          ),
        ),
        icon: Icon(
          Icons.compare_arrows_rounded,
          size: 20,
          color: isDark ? AppColors.darkPrimary : AppColors.primary,
        ),
        label: Text(
          'Compare This Market',
          style: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkPrimary : AppColors.primary,
          ),
        ),
      ),
    );
  }

  Widget _overviewStatTile(
    BuildContext context, {
    required String label,
    required String value,
    required String subtext,
    required IconData icon,
    required bool isDark,
    required TextTheme textTheme,
  }) {
    return SizedBox(
      width: 135,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    color: isDark
                        ? AppColors.darkTextMuted
                        : AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ),
          Text(
            subtext,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 10,
              color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _returnRow(
    String label,
    String value,
    bool isDark,
    TextTheme textTheme, {
    bool isMinus = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: isMinus
                ? (isDark ? AppColors.darkError : AppColors.error)
                : (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _priceColumn(
    String label,
    String value,
    bool isDark,
    TextTheme textTheme, {
    bool isBold = false,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: isBold
                ? (isDark ? AppColors.darkPrimary : AppColors.primary)
                : (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(
    String label,
    String value,
    bool isDark,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
              fontWeight: FontWeight.bold,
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
