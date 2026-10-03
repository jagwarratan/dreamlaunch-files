import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/markets/market_explorer_card.dart';
import '../../widgets/markets/market_explorer_empty_state.dart';
import '../../widgets/markets/market_explorer_header.dart';
import '../../widgets/markets/market_explorer_toolbar.dart';
import 'mandi_details_screen.dart';

/// Phase 6 & Phase 7 — Market Explorer & Mandi Details Screen.
/// Optimized scroll architecture using CustomScrollView & slivers.
/// Seamlessly transitions to Mandi Details screen when a market is selected.
class MarketsScreen extends StatefulWidget {
  const MarketsScreen({super.key});

  @override
  State<MarketsScreen> createState() => _MarketsScreenState();
}

class _MarketsScreenState extends State<MarketsScreen> {
  String _searchQuery = '';
  String _selectedCrop = 'All Crops';
  String _selectedLocation = 'All Locations';
  MarketSortOption _sortOption = MarketSortOption.highestNetReturn;

  MarketExplorerItem? _selectedItemForDetails;

  late final List<MarketExplorerItem> _allItems;
  late List<MarketExplorerItem> _filteredItems;

  @override
  void initState() {
    super.initState();
    _allItems = MarketExplorerService.getDemoItems();
    _updateFilteredItems();
  }

  void _updateFilteredItems() {
    _filteredItems = MarketExplorerService.filterAndSort(
      items: _allItems,
      searchQuery: _searchQuery,
      selectedCrop: _selectedCrop,
      selectedLocation: _selectedLocation,
      sortOption: _sortOption,
    );
  }

  void _resetFilters() {
    setState(() {
      _searchQuery = '';
      _selectedCrop = 'All Crops';
      _selectedLocation = 'All Locations';
      _sortOption = MarketSortOption.highestNetReturn;
      _updateFilteredItems();
    });
  }

  void _onSearchChanged(String val) {
    if (_searchQuery != val) {
      setState(() {
        _searchQuery = val;
        _updateFilteredItems();
      });
    }
  }

  void _onCropChanged(String val) {
    if (_selectedCrop != val) {
      setState(() {
        _selectedCrop = val;
        _updateFilteredItems();
      });
    }
  }

  void _onLocationChanged(String val) {
    if (_selectedLocation != val) {
      setState(() {
        _selectedLocation = val;
        _updateFilteredItems();
      });
    }
  }

  void _onSortChanged(MarketSortOption val) {
    if (_sortOption != val) {
      setState(() {
        _sortOption = val;
        _updateFilteredItems();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // If a mandi item is selected, render MandiDetailsScreen
    if (_selectedItemForDetails != null) {
      return MandiDetailsScreen(
        item: _selectedItemForDetails!,
        onBack: () => setState(() => _selectedItemForDetails = null),
      );
    }

    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.all(Responsive.screenPadding(context)),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // 1. Header & Greeting
              const MarketExplorerHeader(),
              const SizedBox(height: AppSpacing.lg16),

              // 2. Search & Discovery Toolbar
              MarketExplorerToolbar(
                searchQuery: _searchQuery,
                selectedCrop: _selectedCrop,
                selectedLocation: _selectedLocation,
                sortOption: _sortOption,
                onSearchChanged: _onSearchChanged,
                onCropChanged: _onCropChanged,
                onLocationChanged: _onLocationChanged,
                onSortChanged: _onSortChanged,
                onClearFilters: _resetFilters,
              ),
              const SizedBox(height: AppSpacing.md12),

              // 3. Result Summary Bar
              _buildSummaryBar(context, _filteredItems.length, isDark, textTheme),
              const SizedBox(height: AppSpacing.md12),
            ]),
          ),
        ),

        // 4. Results List / Grid or Empty State
        if (_filteredItems.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.screenPadding(context),
            ),
            sliver: SliverToBoxAdapter(
              child: MarketExplorerEmptyState(onClearFilters: _resetFilters),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.screenPadding(context),
            ),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.crossAxisExtent >= 992;

                if (isDesktop) {
                  return SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppSpacing.md12,
                      mainAxisSpacing: AppSpacing.md12,
                      mainAxisExtent: 310,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = _filteredItems[index];
                        return MarketExplorerCard(
                          item: item,
                          isHighestReturnInResults: index == 0 &&
                              _sortOption == MarketSortOption.highestNetReturn,
                          onViewDetails: () {
                            setState(() {
                              _selectedItemForDetails = item;
                            });
                          },
                        );
                      },
                      childCount: _filteredItems.length,
                    ),
                  );
                } else {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = _filteredItems[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md12),
                          child: MarketExplorerCard(
                            item: item,
                            isHighestReturnInResults: index == 0 &&
                                _sortOption == MarketSortOption.highestNetReturn,
                            onViewDetails: () {
                              setState(() {
                                _selectedItemForDetails = item;
                              });
                            },
                          ),
                        );
                      },
                      childCount: _filteredItems.length,
                    ),
                  );
                }
              },
            ),
          ),

        SliverToBoxAdapter(
          child: SizedBox(height: AppSpacing.xxl32),
        ),
      ],
    );
  }

  Widget _buildSummaryBar(
    BuildContext context,
    int count,
    bool isDark,
    TextTheme textTheme,
  ) {
    final activeFilters = <String>[];
    if (_selectedCrop != 'All Crops') activeFilters.add(_selectedCrop);
    if (_selectedLocation != 'All Locations') activeFilters.add(_selectedLocation);
    if (_searchQuery.trim().isNotEmpty) activeFilters.add('"${_searchQuery.trim()}"');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Text(
                '$count ${count == 1 ? 'market' : 'markets'} found',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
              if (activeFilters.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.sm8),
                Flexible(
                  child: Text(
                    '• ${activeFilters.join(" • ")}',
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkPrimary
                          : AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Text(
          'Sorted by ${_sortOption.label.toLowerCase()}',
          style: textTheme.bodySmall?.copyWith(
            fontSize: 11,
            color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
