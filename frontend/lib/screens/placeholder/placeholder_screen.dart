import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/responsive/responsive.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_chip.dart';
import '../../widgets/stat_card.dart';

/// MandiMitra — Phase 2 Design System Showcase Screen
/// Demonstrates typography, colors, responsive layouts, buttons, inputs, chips, and cards.
class PlaceholderScreen extends StatefulWidget {
  const PlaceholderScreen({super.key});

  @override
  State<PlaceholderScreen> createState() => _PlaceholderScreenState();
}

class _PlaceholderScreenState extends State<PlaceholderScreen> {
  String _selectedCategory = 'Wheat';

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final padding = Responsive.screenPadding(context);
    final gridCols = Responsive.gridColumns(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xs4),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: AppRadius.borderSM,
              ),
              child: const Icon(Icons.agriculture, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: AppSpacing.sm8),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg16),
            child: AppChip.verified(label: 'Design System v2.0'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header Banner ──────────────────────────────────────────────
                AppCard(
                  backgroundColor: AppColors.primaryContainer,
                  borderColor: AppColors.primary.withValues(alpha: 0.3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.md12),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: AppRadius.borderMD,
                              border: Border.all(color: AppColors.primary),
                            ),
                            child: const Icon(
                              Icons.palette_outlined,
                              size: 32,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.lg16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'MandiMitra Design System Showcase',
                                  style: textTheme.headlineSmall?.copyWith(
                                    color: AppColors.onPrimaryContainer,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs4),
                                Text(
                                  'Phase 2 Complete — Design tokens, responsive foundations, and semantic component styles ready for feature screens.',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 1. Color Palette Swatches ──────────────────────────────────
                _SectionTitle(
                  title: '1. Semantic Color System',
                  subtitle: 'Agriculture-inspired palette with dedicated semantic roles',
                ),
                const SizedBox(height: AppSpacing.lg16),
                Wrap(
                  spacing: AppSpacing.md12,
                  runSpacing: AppSpacing.md12,
                  children: [
                    _ColorSwatch(name: 'Primary', color: AppColors.primary, onColor: Colors.white),
                    _ColorSwatch(name: 'Secondary', color: AppColors.secondary, onColor: Colors.white),
                    _ColorSwatch(name: 'Accent Amber', color: AppColors.accent, onColor: Colors.black87),
                    _ColorSwatch(name: 'Background', color: AppColors.background, onColor: Colors.black87),
                    _ColorSwatch(name: 'Surface', color: AppColors.surface, onColor: Colors.black87),
                    _ColorSwatch(name: 'Price UP', color: AppColors.priceUp, onColor: Colors.white),
                    _ColorSwatch(name: 'Price DOWN', color: AppColors.priceDown, onColor: Colors.white),
                    _ColorSwatch(name: 'Warning', color: AppColors.warning, onColor: Colors.white),
                    _ColorSwatch(name: 'Info', color: AppColors.info, onColor: Colors.white),
                  ],
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 2. Reusable Chips & Badges ───────────────────────────────
                _SectionTitle(
                  title: '2. Badges, Chips & Status Indicators',
                  subtitle: 'Semantic badges for mandi verification, price trends, and categories',
                ),
                const SizedBox(height: AppSpacing.lg16),
                Wrap(
                  spacing: AppSpacing.sm8,
                  runSpacing: AppSpacing.sm8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    AppChip.verified(),
                    AppChip.priceUp(label: '+₹150 (2.4%)'),
                    AppChip.priceDown(label: '-₹80 (1.1%)'),
                    AppChip(
                      label: 'Wheat (Gehun)',
                      style: AppChipStyle.accent,
                      isSelected: true,
                    ),
                    AppChip(
                      label: 'High Demand',
                      style: AppChipStyle.warning,
                    ),
                    AppChip(
                      label: 'APMC Regulated',
                      style: AppChipStyle.info,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md12),
                Wrap(
                  spacing: AppSpacing.sm8,
                  children: ['Wheat', 'Rice', 'Cotton', 'Mustard', 'Soybean', 'Pulses'].map((cat) {
                    final selected = _selectedCategory == cat;
                    return AppChip(
                      label: cat,
                      style: AppChipStyle.primary,
                      isSelected: selected,
                      onTap: () => setState(() => _selectedCategory = cat),
                    );
                  }).toList(),
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 3. Metric Stat Cards ─────────────────────────────────────
                _SectionTitle(
                  title: '3. Metric & Stat Cards (Responsive Grid)',
                  subtitle: 'StatCard widgets adapting to screen width (Cols: $gridCols)',
                ),
                const SizedBox(height: AppSpacing.lg16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    return GridView.count(
                      crossAxisCount: gridCols,
                      crossAxisSpacing: AppSpacing.lg16,
                      mainAxisSpacing: AppSpacing.lg16,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: isDesktop ? 2.2 : 1.8,
                      children: const [
                        StatCard(
                          label: 'Highest Modal Price',
                          value: '₹2,580 / Qtl',
                          subtitle: 'Ujjain Grain Mandi, MP',
                          valueColor: AppColors.primary,
                          leading: Icon(Icons.currency_rupee, size: 16, color: AppColors.primary),
                          trendLabel: '+2.1%',
                          isTrendUp: true,
                        ),
                        StatCard(
                          label: 'Estimated Net Return',
                          value: '₹22,100',
                          subtitle: 'After transport & mandi fees',
                          valueColor: AppColors.secondary,
                          leading: Icon(Icons.account_balance_wallet, size: 16, color: AppColors.secondary),
                          trendLabel: '+₹1,400',
                          isTrendUp: true,
                        ),
                        StatCard(
                          label: 'Transport Estimate',
                          value: '₹1,850',
                          subtitle: '45 km • Single Medium Axle',
                          valueColor: AppColors.accentDark,
                          leading: Icon(Icons.local_shipping, size: 16, color: AppColors.accentDark),
                          trendLabel: '-₹120',
                          isTrendUp: false,
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 4. Form Inputs Showcase ──────────────────────────────────
                _SectionTitle(
                  title: '4. Input Controls & Search',
                  subtitle: 'Clean, accessible form field styling with focus & hover states',
                ),
                const SizedBox(height: AppSpacing.lg16),
                AppCard(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Search crop or mandi (e.g. Wheat, Azadpur)...',
                                prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md12),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.tune, size: 18),
                            label: const Text('Filters'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 5. Buttons Showcase ──────────────────────────────────────
                _SectionTitle(
                  title: '5. Button Hierarchy',
                  subtitle: 'Primary, Secondary Outlined, Text, and Icon Buttons',
                ),
                const SizedBox(height: AppSpacing.lg16),
                Wrap(
                  spacing: AppSpacing.md12,
                  runSpacing: AppSpacing.md12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.explore, size: 18),
                      label: const Text('Explore Markets'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.compare_arrows, size: 18),
                      label: const Text('Compare Mandis'),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.calculate, size: 18),
                      label: const Text('Transport Calculator'),
                    ),
                    const ElevatedButton(
                      onPressed: null,
                      child: Text('Disabled Action'),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.xxl32),

                // ── 6. Typography Scale ───────────────────────────────────────
                _SectionTitle(
                  title: '6. Inter Typography Scale',
                  subtitle: 'Responsive type scale powered by Google Fonts Inter',
                ),
                const SizedBox(height: AppSpacing.lg16),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Headline Large (32px)', style: textTheme.headlineLarge),
                      const SizedBox(height: AppSpacing.xs4),
                      Text('Headline Medium (28px)', style: textTheme.headlineMedium),
                      const SizedBox(height: AppSpacing.xs4),
                      Text('Headline Small (24px)', style: textTheme.headlineSmall),
                      const SizedBox(height: AppSpacing.xs4),
                      Text('Title Large (20px)', style: textTheme.titleLarge),
                      const SizedBox(height: AppSpacing.xs4),
                      Text('Body Medium (14px) — MandiMitra enables farmers to make data-driven decisions.', style: textTheme.bodyMedium),
                      const SizedBox(height: AppSpacing.xs4),
                      Text('Label Small (11px) — SIH Prototype 2026', style: textTheme.labelSmall),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl32),
                Center(
                  child: Text(
                    AppConstants.demoDisclaimer,
                    style: textTheme.bodySmall?.copyWith(color: AppColors.textHint),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs4),
        Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;
  final Color onColor;

  const _ColorSwatch({
    required this.name,
    required this.color,
    required this.onColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(AppSpacing.md12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.borderMD,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: onColor,
            ),
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: onColor.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
