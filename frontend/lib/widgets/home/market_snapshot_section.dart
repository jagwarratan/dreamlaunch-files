import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// MandiMitra — Today's Market Snapshot Section
class MarketSnapshotSection extends StatelessWidget {
  final VoidCallback onExploreTap;

  const MarketSnapshotSection({
    super.key,
    required this.onExploreTap,
  });

  @override
  Widget build(BuildContext context) {
    final gridCols = Responsive.gridColumns(context);
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final sampleData = const [
      _SnapshotItem(
        crop: 'Wheat (Gehun)',
        category: 'Cereals',
        price: '₹2,540',
        unit: 'per Qtl',
        mandi: 'Dewas Mandi, MP',
        trend: '+1.8%',
        isTrendUp: true,
        icon: Icons.grass,
      ),
      _SnapshotItem(
        crop: 'Tomato (Tamatar)',
        category: 'Vegetables',
        price: '₹1,920',
        unit: 'per Qtl',
        mandi: 'Indore Mandi, MP',
        trend: '0.0%',
        isTrendUp: true,
        icon: Icons.eco,
      ),
      _SnapshotItem(
        crop: 'Potato (Aloo)',
        category: 'Vegetables',
        price: '₹1,540',
        unit: 'per Qtl',
        mandi: 'Ujjain Mandi, MP',
        trend: '+1.2%',
        isTrendUp: true,
        icon: Icons.center_focus_strong,
      ),
      _SnapshotItem(
        crop: 'Mustard (Sarson)',
        category: 'Oilseeds',
        price: '₹5,240',
        unit: 'per Qtl',
        mandi: 'Dewas Mandi, MP',
        trend: '+2.8%',
        isTrendUp: true,
        icon: Icons.filter_vintage,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.md12,
                      runSpacing: AppSpacing.xs4,
                      children: [
                        Text(
                          "Today's Market Snapshot",
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colorScheme.primary,
                          ),
                        ),
                        AppChip(
                          label: 'Prototype • Simulated Market Data',
                          style: AppChipStyle.neutral,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs4),
                    Text(
                      'Explore sample mandi prices across selected crops.',
                      style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (isDesktop)
                TextButton.icon(
                  onPressed: onExploreTap,
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  label: const Text('View All Markets'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl24),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: sampleData.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridCols > 2 ? 4 : (gridCols == 2 ? 2 : 1),
              crossAxisSpacing: AppSpacing.lg16,
              mainAxisSpacing: AppSpacing.lg16,
              childAspectRatio: isDesktop ? 1.4 : 1.6,
            ),
            itemBuilder: (context, index) {
              final item = sampleData[index];
              return _SnapshotCard(item: item, onTap: onExploreTap);
            },
          ),
        ],
      ),
    );
  }
}

class _SnapshotItem {
  final String crop;
  final String category;
  final String price;
  final String unit;
  final String mandi;
  final String trend;
  final bool isTrendUp;
  final IconData icon;

  const _SnapshotItem({
    required this.crop,
    required this.category,
    required this.price,
    required this.unit,
    required this.mandi,
    required this.trend,
    required this.isTrendUp,
    required this.icon,
  });
}

class _SnapshotCard extends StatelessWidget {
  final _SnapshotItem item;
  final VoidCallback onTap;

  const _SnapshotCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(item.icon, size: 18, color: colorScheme.primary),
                  const SizedBox(width: AppSpacing.sm8),
                  Text(
                    item.category,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
              item.isTrendUp
                  ? AppChip.priceUp(label: item.trend)
                  : AppChip.priceDown(label: item.trend),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.crop,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    item.price,
                    style: textTheme.headlineSmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs4),
                  Text(
                    item.unit,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 14, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  item.mandi,
                  style: textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
