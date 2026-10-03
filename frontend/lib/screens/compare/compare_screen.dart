import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../services/market_explorer_service.dart';
import '../../widgets/compare/add_market_modal.dart';
import '../../widgets/compare/compare_card.dart';
import '../../widgets/compare/compare_empty_state.dart';
import '../../widgets/compare/compare_header.dart';
import '../../widgets/compare/compare_summary_section.dart';

/// Phase 8 — Mandi Comparison Screen.
/// Provides side-by-side market comparison focusing on Estimated Net Return.
class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  final List<MarketExplorerItem> _selectedMarkets = [];

  @override
  void initState() {
    super.initState();
    // Initialize with 2 default demo markets for immediate comparison display
    final allDemo = MarketExplorerService.getDemoItems();
    if (allDemo.length >= 2) {
      // Find Dewas & Ujjain Wheat demo items for Indore farmer scenario
      final dewasItem = allDemo.firstWhere(
        (e) => e.mandi.id == 'm_dewas_wheat',
        orElse: () => allDemo[0],
      );
      final ujjainItem = allDemo.firstWhere(
        (e) => e.mandi.id == 'm_ujjain_wheat',
        orElse: () => allDemo[1],
      );

      _selectedMarkets.add(dewasItem);
      _selectedMarkets.add(ujjainItem);
    }
  }

  void _addMarket(MarketExplorerItem item) {
    if (_selectedMarkets.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum 3 markets can be compared at once.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (_selectedMarkets.any((e) => e.mandi.id == item.mandi.id)) {
      return;
    }

    setState(() {
      _selectedMarkets.add(item);
    });
  }

  void _removeMarket(int index) {
    setState(() {
      _selectedMarkets.removeAt(index);
    });
  }

  void _showAddModal() {
    if (_selectedMarkets.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum 3 markets can be compared at once.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddMarketModal(
        currentlySelected: _selectedMarkets,
        onMarketSelected: _addMarket,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    // Find highest net return value among currently selected
    double maxNetReturn = 0;
    for (final item in _selectedMarkets) {
      if (item.estimate.netReturn > maxNetReturn) {
        maxNetReturn = item.estimate.netReturn;
      }
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(Responsive.screenPadding(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header & Greeting
          const CompareHeader(),
          const SizedBox(height: AppSpacing.lg16),

          // 2. Control Toolbar Area
          _buildControlToolbar(context, isDark, textTheme),
          const SizedBox(height: AppSpacing.md12),

          // 3. Main Comparison Area or Empty State
          if (_selectedMarkets.isEmpty)
            CompareEmptyState(onAddMarket: _showAddModal)
          else ...[
            LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 992;

                if (isDesktop) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _selectedMarkets.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final isBest = item.estimate.netReturn == maxNetReturn &&
                          maxNetReturn > 0;

                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: index < _selectedMarkets.length - 1
                                ? AppSpacing.md12
                                : 0,
                          ),
                          child: CompareCard(
                            item: item,
                            isHighestReturn: isBest,
                            onRemove: () => _removeMarket(index),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                } else {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _selectedMarkets.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: AppSpacing.md12),
                    itemBuilder: (context, index) {
                      final item = _selectedMarkets[index];
                      final isBest = item.estimate.netReturn == maxNetReturn &&
                          maxNetReturn > 0;

                      return CompareCard(
                        item: item,
                        isHighestReturn: isBest,
                        onRemove: () => _removeMarket(index),
                      );
                    },
                  );
                }
              },
            ),
            const SizedBox(height: AppSpacing.lg16),

            // 4. Comparative Summary Section & Educational Box
            CompareSummarySection(selectedMarkets: _selectedMarkets),
          ],

          const SizedBox(height: AppSpacing.xxl32),
        ],
      ),
    );
  }

  Widget _buildControlToolbar(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    final canAdd = _selectedMarkets.length < 3;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_selectedMarkets.length} ${_selectedMarkets.length == 1 ? 'market' : 'markets'} selected',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            Text(
              'Compare up to 3 markets side by side',
              style: textTheme.bodySmall?.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: canAdd ? _showAddModal : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: isDark ? AppColors.darkPrimary : AppColors.primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: isDark
                ? AppColors.darkSurfaceVariant
                : AppColors.surfaceVariant,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md12,
              vertical: AppSpacing.sm8,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.xs4),
            ),
          ),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('+ Add Market'),
        ),
      ],
    );
  }
}
