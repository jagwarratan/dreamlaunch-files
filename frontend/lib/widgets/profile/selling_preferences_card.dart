import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/app_card.dart';

/// Card showing farmer selling preferences for mandi searches.
class SellingPreferencesCard extends StatelessWidget {
  final String preferredCrop;
  final double defaultQuantityQtl;
  final double preferredRadiusKm;

  const SellingPreferencesCard({
    super.key,
    required this.preferredCrop,
    required this.defaultQuantityQtl,
    required this.preferredRadiusKm,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune_rounded,
                size: 20,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Selling Preferences',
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
          _preferenceRow('Preferred Crop', preferredCrop, isDark, textTheme),
          _preferenceRow(
            'Default Quantity',
            '${defaultQuantityQtl.toStringAsFixed(0)} Qtl',
            isDark,
            textTheme,
          ),
          _preferenceRow(
            'Preferred Mandi Radius',
            '${preferredRadiusKm.toStringAsFixed(0)} km',
            isDark,
            textTheme,
          ),
          _preferenceRow('Preferred Unit', 'Quintal', isDark, textTheme),
        ],
      ),
    );
  }

  Widget _preferenceRow(
    String label,
    String value,
    bool isDark,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
