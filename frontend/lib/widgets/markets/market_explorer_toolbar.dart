import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/app_card.dart';

/// Toolbar for Market Explorer offering text search, crop filter, location filter, and sorting.
class MarketExplorerToolbar extends StatelessWidget {
  final String searchQuery;
  final String selectedCrop;
  final String selectedLocation;
  final MarketSortOption sortOption;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onCropChanged;
  final ValueChanged<String> onLocationChanged;
  final ValueChanged<MarketSortOption> onSortChanged;
  final VoidCallback onClearFilters;

  const MarketExplorerToolbar({
    super.key,
    required this.searchQuery,
    required this.selectedCrop,
    required this.selectedLocation,
    required this.sortOption,
    required this.onSearchChanged,
    required this.onCropChanged,
    required this.onLocationChanged,
    required this.onSortChanged,
    required this.onClearFilters,
  });

  static const List<String> crops = [
    'All Crops',
    'Wheat',
    'Rice',
    'Tomato',
    'Potato',
    'Onion',
    'Mustard',
  ];

  static const List<String> locations = [
    'All Locations',
    'Indore',
    'Dewas',
    'Ujjain',
    'Delhi',
  ];

  bool get _hasActiveFilters =>
      searchQuery.isNotEmpty ||
      selectedCrop != 'All Crops' ||
      selectedLocation != 'All Locations' ||
      sortOption != MarketSortOption.highestNetReturn;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Search Field + Clear Filters
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search mandi, crop or location...',
                    hintStyle: textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.darkTextHint
                          : AppColors.textHint,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: isDark ? AppColors.darkPrimary : AppColors.primary,
                    ),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () => onSearchChanged(''),
                          )
                        : null,
                    filled: true,
                    fillColor: isDark
                        ? AppColors.darkSurfaceVariant
                        : AppColors.surfaceVariant,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md12,
                      vertical: AppSpacing.sm8,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.xs4),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.border,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.xs4),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.border,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.xs4),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.darkPrimary : AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
              if (_hasActiveFilters) ...[
                const SizedBox(width: AppSpacing.sm8),
                TextButton.icon(
                  onPressed: onClearFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 16),
                  label: const Text('Clear'),
                  style: TextButton.styleFrom(
                    foregroundColor: isDark
                        ? AppColors.darkWarning
                        : AppColors.warning,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md12),

          // Row 2: Crop Filter, Location Filter, Sort Selector
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;

              if (isWide) {
                return Row(
                  children: [
                    Expanded(child: _buildCropDropdown(isDark, textTheme)),
                    const SizedBox(width: AppSpacing.md12),
                    Expanded(child: _buildLocationDropdown(isDark, textTheme)),
                    const SizedBox(width: AppSpacing.md12),
                    Expanded(child: _buildSortDropdown(isDark, textTheme)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: _buildCropDropdown(isDark, textTheme)),
                        const SizedBox(width: AppSpacing.sm8),
                        Expanded(child: _buildLocationDropdown(isDark, textTheme)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm8),
                    _buildSortDropdown(isDark, textTheme),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCropDropdown(bool isDark, TextTheme textTheme) {
    return DropdownButtonFormField<String>(
      initialValue: selectedCrop,
      isExpanded: true,
      decoration: _dropdownDecoration(
        isDark,
        textTheme,
        label: 'Crop',
        icon: Icons.grass_outlined,
      ),
      dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
      items: crops.map((c) {
        return DropdownMenuItem<String>(
          value: c,
          child: Text(
            c,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) onCropChanged(val);
      },
    );
  }

  Widget _buildLocationDropdown(bool isDark, TextTheme textTheme) {
    return DropdownButtonFormField<String>(
      initialValue: selectedLocation,
      isExpanded: true,
      decoration: _dropdownDecoration(
        isDark,
        textTheme,
        label: 'Location',
        icon: Icons.location_on_outlined,
      ),
      dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
      items: locations.map((loc) {
        return DropdownMenuItem<String>(
          value: loc,
          child: Text(
            loc,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) onLocationChanged(val);
      },
    );
  }

  Widget _buildSortDropdown(bool isDark, TextTheme textTheme) {
    return DropdownButtonFormField<MarketSortOption>(
      initialValue: sortOption,
      isExpanded: true,
      decoration: _dropdownDecoration(
        isDark,
        textTheme,
        label: 'Sort By',
        icon: Icons.sort_rounded,
      ),
      dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
      items: MarketSortOption.values.map((opt) {
        return DropdownMenuItem<MarketSortOption>(
          value: opt,
          child: Text(
            opt.label,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),
      onChanged: (val) {
        if (val != null) onSortChanged(val);
      },
    );
  }

  InputDecoration _dropdownDecoration(
    bool isDark,
    TextTheme textTheme, {
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: textTheme.bodySmall?.copyWith(
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
      prefixIcon: Icon(
        icon,
        size: 18,
        color: isDark ? AppColors.darkPrimary : AppColors.primary,
      ),
      filled: true,
      fillColor: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm8,
        vertical: AppSpacing.xs4,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xs4),
        borderSide: BorderSide(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xs4),
        borderSide: BorderSide(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xs4),
        borderSide: BorderSide(
          color: isDark ? AppColors.darkPrimary : AppColors.primary,
          width: 1.5,
        ),
      ),
    );
  }
}
