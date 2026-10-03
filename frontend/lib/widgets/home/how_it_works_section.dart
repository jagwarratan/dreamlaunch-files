import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../app_card.dart';

/// MandiMitra — How It Works Section
class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final gridCols = Responsive.gridColumns(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final steps = const [
      _StepData(
        number: '01',
        title: 'Choose Your Crop',
        description: 'Select wheat, rice, tomato, potato, or other regional agricultural produce.',
        icon: Icons.agriculture_outlined,
      ),
      _StepData(
        number: '02',
        title: 'Enter Quantity & Location',
        description: 'Provide your harvest weight in quintals and your farm or district location.',
        icon: Icons.scale_outlined,
      ),
      _StepData(
        number: '03',
        title: 'Compare Nearby Mandis',
        description: 'Instantly view modal prices, distance (km), and transport rates across markets.',
        icon: Icons.compare_arrows_outlined,
      ),
      _StepData(
        number: '04',
        title: 'Estimate Net Return',
        description: 'Calculate net return after deducting transport costs to pick your best market.',
        icon: Icons.account_balance_wallet_outlined,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How MandiMitra Works',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            '4 simple steps to smarter market decision support',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.xl24),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: steps.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridCols > 2 ? 4 : (gridCols == 2 ? 2 : 1),
              crossAxisSpacing: AppSpacing.lg16,
              mainAxisSpacing: AppSpacing.lg16,
              childAspectRatio: Responsive.isDesktop(context) ? 1.15 : 1.35,
            ),
            itemBuilder: (context, index) {
              final step = steps[index];
              return _StepCard(step: step);
            },
          ),
        ],
      ),
    );
  }
}

class _StepData {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const _StepData({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class _StepCard extends StatelessWidget {
  final _StepData step;

  const _StepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: AppRadius.borderMD,
                ),
                child: Icon(step.icon, color: colorScheme.primary, size: 22),
              ),
              Text(
                step.number,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md12),
          Text(
            step.title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs4),
          Expanded(
            child: Text(
              step.description,
              style: textTheme.bodySmall?.copyWith(
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
