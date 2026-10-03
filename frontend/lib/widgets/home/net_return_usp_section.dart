import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// MandiMitra — Net Return USP Section (Section 4)
/// Highlights why comparing estimated net returns after transport yields better decisions than raw mandi prices.
class NetReturnUspSection extends StatelessWidget {
  const NetReturnUspSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Badge
          AppChip(
            label: 'Core Differentiator',
            style: AppChipStyle.accent,
          ),
          const SizedBox(height: AppSpacing.md12),

          // Main Headline
          Text(
            "Don't just compare prices.\nCompare estimated net returns.",
            style: (isDesktop ? textTheme.headlineLarge : textTheme.headlineSmall)?.copyWith(
              fontWeight: FontWeight.w800,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            'A higher mandi price does not always mean a higher final return.',
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: AppSpacing.xl24),

          // Side-by-Side Comparison Cards
          isDesktop
              ? Row(
                  children: const [
                    Expanded(
                      child: _MandiCard(
                        mandi: 'MANDI A — Azadpur Mandi',
                        grossReturn: '₹26,500',
                        transportCost: '− ₹1,500',
                        netReturn: '₹25,000',
                        isWinner: false,
                        note: 'Higher price, but higher transport costs',
                      ),
                    ),
                    SizedBox(width: AppSpacing.lg16),
                    Expanded(
                      child: _MandiCard(
                        mandi: 'MANDI B — Karnal Mandi',
                        grossReturn: '₹25,800',
                        transportCost: '− ₹360',
                        netReturn: '₹25,440',
                        isWinner: true,
                        note: '+₹440 higher estimated return despite lower gross price!',
                      ),
                    ),
                  ],
                )
              : Column(
                  children: const [
                    _MandiCard(
                      mandi: 'MANDI A — Azadpur Mandi',
                      grossReturn: '₹26,500',
                      transportCost: '− ₹1,500',
                      netReturn: '₹25,000',
                      isWinner: false,
                      note: 'Higher price, but higher transport costs',
                    ),
                    SizedBox(height: AppSpacing.lg16),
                    _MandiCard(
                      mandi: 'MANDI B — Karnal Mandi',
                      grossReturn: '₹25,800',
                      transportCost: '− ₹360',
                      netReturn: '₹25,440',
                      isWinner: true,
                      note: '+₹440 higher estimated return despite lower gross price!',
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _MandiCard extends StatelessWidget {
  final String mandi;
  final String grossReturn;
  final String transportCost;
  final String netReturn;
  final bool isWinner;
  final String note;

  const _MandiCard({
    required this.mandi,
    required this.grossReturn,
    required this.transportCost,
    required this.netReturn,
    required this.isWinner,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      backgroundColor: isWinner
          ? colorScheme.primaryContainer.withValues(alpha: 0.6)
          : colorScheme.surface,
      borderColor: isWinner
          ? colorScheme.primary
          : colorScheme.outline,
      padding: const EdgeInsets.all(AppSpacing.xl24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  mandi,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isWinner ? colorScheme.onPrimaryContainer : colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isWinner)
                AppChip(
                  label: 'Higher Profit',
                  style: AppChipStyle.success,
                  icon: Icon(Icons.star, size: 14, color: colorScheme.primary),
                  compact: true,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg16),

          _Row(label: 'Gross Return', value: grossReturn),
          const SizedBox(height: AppSpacing.xs4),
          _Row(
            label: 'Estimated Transport',
            value: transportCost,
            valueColor: AppColors.warning,
          ),

          const SizedBox(height: AppSpacing.lg16),
          const Divider(),
          const SizedBox(height: AppSpacing.md12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ESTIMATED NET RETURN',
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isWinner ? colorScheme.onPrimaryContainer : colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                netReturn,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: isWinner ? colorScheme.primary : colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm8),
          Text(
            note,
            style: textTheme.bodySmall?.copyWith(
              color: isWinner ? colorScheme.primary : colorScheme.onSurfaceVariant,
              fontWeight: isWinner ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _Row({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: textTheme.bodySmall),
        Text(
          value,
          style: textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
