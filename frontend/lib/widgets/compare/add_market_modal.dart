import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';

/// Modal bottom sheet allowing users to pick a mandi to add to the comparison screen.
class AddMarketModal extends StatelessWidget {
  final List<MarketExplorerItem> currentlySelected;
  final ValueChanged<MarketExplorerItem> onMarketSelected;

  const AddMarketModal({
    super.key,
    required this.currentlySelected,
    required this.onMarketSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    final allItems = MarketExplorerService.getDemoItems();
    final selectedIds = currentlySelected.map((e) => e.mandi.id).toSet();
    final available = allItems.where((e) => !selectedIds.contains(e.mandi.id)).toList();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.md12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add Market to Compare',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            'Select up to 3 markets for side-by-side net return analysis.',
            style: textTheme.bodySmall?.copyWith(
              color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.md12),
          const Divider(),
          const SizedBox(height: AppSpacing.sm8),
          if (available.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg16),
              child: Center(
                child: Text(
                  'All available demo markets are already selected.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                  ),
                ),
              ),
            )
          else
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: available.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = available[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs4,
                      vertical: AppSpacing.xs4,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(AppSpacing.xs4),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkPrimaryContainer
                            : AppColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Text(item.cropEmoji, style: const TextStyle(fontSize: 16)),
                    ),
                    title: Text(
                      item.mandi.name,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      '${item.mandi.district}, ${item.mandi.state} • ${item.cropName} • ${item.mandi.distanceKm.toStringAsFixed(0)} km',
                      style: textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${item.price.modalPrice.toStringAsFixed(0)} / Qtl',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark ? AppColors.darkPrimary : AppColors.primary,
                          ),
                        ),
                        Text(
                          'Est. Net: ₹${item.estimate.netReturn.toStringAsFixed(0)}',
                          style: textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      onMarketSelected(item);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
