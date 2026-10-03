import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../models/mandi.dart';
import '../../models/market_price.dart';
import '../../services/calculation_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/market_check_card.dart';
import '../../widgets/dashboard/market_insight_panel.dart';
import '../../widgets/dashboard/market_result_card.dart';

/// Phase 5 — Farmer Decision Dashboard Screen.
/// Provides market check capabilities, mandi comparisons based on net return,
/// and responsive farmer-friendly decision support.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _hasSearched = false;
  MarketCheckQuery _currentQuery = const MarketCheckQuery(
    crop: 'Wheat',
    quantityQtl: 10.0,
    location: 'Indore',
  );
  List<MandiSearchResult> _results = [];

  void _handleSearch(MarketCheckQuery query) {
    final generatedResults = _generateDemoResults(query);
    setState(() {
      _currentQuery = query;
      _results = generatedResults;
      _hasSearched = true;
    });
  }

  /// Generates demo mandis and calculates returns using CalculationService.
  List<MandiSearchResult> _generateDemoResults(MarketCheckQuery query) {
    final cropMultiplier = _getCropMultiplier(query.crop);

    // Base demo mandi definitions for locations
    final List<Map<String, dynamic>> rawMandis;
    switch (query.location) {
      case 'Dewas':
        rawMandis = [
          {
            'id': 'm_dewas_1',
            'name': 'Dewas Main Mandi',
            'district': 'Dewas',
            'state': 'Madhya Pradesh',
            'distanceKm': 12.0,
            'basePrice': 2410.0,
            'trend': 1.8,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
          {
            'id': 'm_indore_1',
            'name': 'Indore Laxmibai Nagar Mandi',
            'district': 'Indore',
            'state': 'Madhya Pradesh',
            'distanceKm': 35.0,
            'basePrice': 2450.0,
            'trend': 3.2,
            'openingTime': '05:30',
            'closingTime': '19:00',
          },
          {
            'id': 'm_ujjain_1',
            'name': 'Ujjain Grain Mandi',
            'district': 'Ujjain',
            'state': 'Madhya Pradesh',
            'distanceKm': 42.0,
            'basePrice': 2390.0,
            'trend': 2.1,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
        ];
        break;

      case 'Ujjain':
        rawMandis = [
          {
            'id': 'm_ujjain_1',
            'name': 'Ujjain Grain Mandi',
            'district': 'Ujjain',
            'state': 'Madhya Pradesh',
            'distanceKm': 10.0,
            'basePrice': 2430.0,
            'trend': 2.4,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
          {
            'id': 'm_indore_1',
            'name': 'Indore Laxmibai Nagar Mandi',
            'district': 'Indore',
            'state': 'Madhya Pradesh',
            'distanceKm': 55.0,
            'basePrice': 2460.0,
            'trend': 3.2,
            'openingTime': '05:30',
            'closingTime': '19:00',
          },
          {
            'id': 'm_dewas_1',
            'name': 'Dewas Main Mandi',
            'district': 'Dewas',
            'state': 'Madhya Pradesh',
            'distanceKm': 44.0,
            'basePrice': 2375.0,
            'trend': -0.5,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
        ];
        break;

      case 'Delhi':
        rawMandis = [
          {
            'id': 'm_azadpur_1',
            'name': 'Azadpur Mandi',
            'district': 'North Delhi',
            'state': 'Delhi',
            'distanceKm': 28.0,
            'basePrice': 2450.0,
            'trend': 3.2,
            'openingTime': '04:00',
            'closingTime': '20:00',
          },
          {
            'id': 'm_okhla_1',
            'name': 'Okhla Mandi',
            'district': 'South Delhi',
            'state': 'Delhi',
            'distanceKm': 14.0,
            'basePrice': 2320.0,
            'trend': 0.8,
            'openingTime': '05:00',
            'closingTime': '18:00',
          },
          {
            'id': 'm_ghazipur_1',
            'name': 'Ghazipur Mandi',
            'district': 'East Delhi',
            'state': 'Delhi',
            'distanceKm': 38.0,
            'basePrice': 2380.0,
            'trend': -1.4,
            'openingTime': '05:30',
            'closingTime': '19:00',
          },
        ];
        break;

      case 'Indore':
      default:
        rawMandis = [
          {
            'id': 'm_dewas_1',
            'name': 'Dewas Main Mandi',
            'district': 'Dewas',
            'state': 'Madhya Pradesh',
            'distanceKm': 38.0,
            'basePrice': 2540.0,
            'trend': 1.8,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
          {
            'id': 'm_ujjain_1',
            'name': 'Ujjain Grain Mandi',
            'district': 'Ujjain',
            'state': 'Madhya Pradesh',
            'distanceKm': 65.0,
            'basePrice': 2580.0,
            'trend': 2.1,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
          {
            'id': 'm_indore_1',
            'name': 'Indore Laxmibai Nagar Mandi',
            'district': 'Indore',
            'state': 'Madhya Pradesh',
            'distanceKm': 8.0,
            'basePrice': 2420.0,
            'trend': 0.8,
            'openingTime': '06:00',
            'closingTime': '18:00',
          },
        ];
        break;
    }

    // Transform into MandiSearchResult objects
    final items = rawMandis.map((raw) {
      final modalPrice = (raw['basePrice'] as double) * cropMultiplier;
      final distanceKm = raw['distanceKm'] as double;

      final mandi = Mandi(
        id: raw['id'],
        name: raw['name'],
        district: raw['district'],
        state: raw['state'],
        latitude: 22.7196,
        longitude: 75.8577,
        distanceKm: distanceKm,
        openingTime: raw['openingTime'],
        closingTime: raw['closingTime'],
      );

      final price = MarketPrice(
        mandiId: raw['id'],
        cropId: query.crop.toLowerCase(),
        minPrice: modalPrice * 0.95,
        modalPrice: modalPrice,
        maxPrice: modalPrice * 1.05,
        percentChange: raw['trend'] as double,
        lastUpdated: DateTime.now().toIso8601String(),
      );

      final estimate = CalculationService.calculate(
        modalPrice: modalPrice,
        quantityQtl: query.quantityQtl,
        distanceKm: distanceKm,
      );

      return MandiSearchResult(
        mandi: mandi,
        price: price,
        estimate: estimate,
      );
    }).toList();

    // Sort by Net Return descending
    items.sort((a, b) => b.estimate.netReturn.compareTo(a.estimate.netReturn));

    // Mark the highest return mandi
    if (items.isNotEmpty) {
      final best = items.first;
      items[0] = MandiSearchResult(
        mandi: best.mandi,
        price: best.price,
        estimate: best.estimate,
        isBestReturn: true,
      );
    }

    return items;
  }

  double _getCropMultiplier(String crop) {
    switch (crop) {
      case 'Rice':
        return 1.28;
      case 'Tomato':
        return 0.75;
      case 'Potato':
        return 0.62;
      case 'Onion':
        return 0.84;
      case 'Mustard':
        return 2.15;
      case 'Wheat':
      default:
        return 1.0;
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
          // Header / Greeting Section
          const DashboardHeader(),
          const SizedBox(height: AppSpacing.lg16),

          // Main Responsive Content Area
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 992;

              if (isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Column: Market Check Form & Results
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MarketCheckCard(
                            onSearch: _handleSearch,
                            initialQuery: _currentQuery,
                          ),
                          const SizedBox(height: AppSpacing.lg16),
                          _buildResultsSection(context, isDark, textTheme),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg16),

                    // Side Column: Insights & Quick Tips
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const MarketInsightPanel(),
                          const SizedBox(height: AppSpacing.md12),
                          _buildQuickTipsCard(context, isDark, textTheme),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MarketCheckCard(
                      onSearch: _handleSearch,
                      initialQuery: _currentQuery,
                    ),
                    const SizedBox(height: AppSpacing.lg16),
                    _buildResultsSection(context, isDark, textTheme),
                    const SizedBox(height: AppSpacing.lg16),
                    const MarketInsightPanel(),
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

  Widget _buildResultsSection(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    if (!_hasSearched) {
      return AppCard(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.xl24,
          horizontal: AppSpacing.md12,
        ),
        child: Column(
          children: [
            Icon(
              Icons.search_outlined,
              size: 48,
              color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
            ),
            const SizedBox(height: AppSpacing.sm8),
            Text(
              'Explore Nearby Mandi Opportunities',
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs4),
            Text(
              'Enter your crop, quantity and location above, then tap "Find Nearby Mandis" to calculate estimated net returns.',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nearby Mandi Results (${_results.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Showing estimates for ${_currentQuery.quantityQtl.toStringAsFixed(0)} Qtl ${_currentQuery.crop} near ${_currentQuery.location}',
                  style: textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md12),

        // List of Mandi Result Cards
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _results.length,
          separatorBuilder: (context, index) =>
              const SizedBox(height: AppSpacing.md12),
          itemBuilder: (context, index) {
            final result = _results[index];
            return MarketResultCard(result: result);
          },
        ),
      ],
    );
  }

  Widget _buildQuickTipsCard(
    BuildContext context,
    bool isDark,
    TextTheme textTheme,
  ) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 20,
                color: isDark ? AppColors.darkPrimary : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.xs4),
              Text(
                'Farmer Tips',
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
          const SizedBox(height: AppSpacing.sm8),
          _tipItem(
            'Check mandi distance before loading produce to avoid unexpected transport charges.',
            isDark,
            textTheme,
          ),
          _tipItem(
            'Higher quantities help lower effective transport cost per quintal.',
            isDark,
            textTheme,
          ),
          _tipItem(
            'Compare net returns rather than raw modal prices for maximum profit.',
            isDark,
            textTheme,
          ),
        ],
      ),
    );
  }

  Widget _tipItem(String text, bool isDark, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.darkPrimary : AppColors.primary,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodySmall?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
