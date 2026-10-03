import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../app_card.dart';

/// MandiMitra — Problem vs Solution Section
/// Theme-aware section explaining traditional selling risks vs MandiMitra solution.
class ProblemSolutionSection extends StatelessWidget {
  const ProblemSolutionSection({super.key});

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
          Text(
            'The Agricultural Selling Dilemma',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            'Why traditional market choices lead to missed income',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.xl24),

          isDesktop
              ? Row(
                  children: const [
                    Expanded(child: _ProblemCard()),
                    SizedBox(width: AppSpacing.lg16),
                    Expanded(child: _SolutionCard()),
                  ],
                )
              : Column(
                  children: const [
                    _ProblemCard(),
                    SizedBox(height: AppSpacing.lg16),
                    _SolutionCard(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _ProblemCard extends StatelessWidget {
  const _ProblemCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      backgroundColor: colorScheme.errorContainer.withValues(alpha: 0.4),
      borderColor: colorScheme.error.withValues(alpha: 0.3),
      padding: const EdgeInsets.all(AppSpacing.xl24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm8),
                decoration: BoxDecoration(
                  color: colorScheme.error.withValues(alpha: 0.15),
                  borderRadius: AppRadius.borderMD,
                ),
                child: Icon(Icons.warning_amber_rounded, color: colorScheme.error, size: 24),
              ),
              const SizedBox(width: AppSpacing.md12),
              Text(
                'The Problem',
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg16),
          Text(
            'Farmers often rely on local word-of-mouth or default to the nearest mandi. '
            'Without transparent visibility into regional prices and transport costs, '
            'they risk selling at lower rates or spending more on haulage than gained in price.',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SolutionCard extends StatelessWidget {
  const _SolutionCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.5),
      borderColor: colorScheme.primary.withValues(alpha: 0.3),
      padding: const EdgeInsets.all(AppSpacing.xl24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm8),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.15),
                  borderRadius: AppRadius.borderMD,
                ),
                child: Icon(Icons.check_circle_outline, color: colorScheme.primary, size: 24),
              ),
              const SizedBox(width: AppSpacing.md12),
              Text(
                'The MandiMitra Solution',
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg16),
          Text(
            'MandiMitra brings mandi prices, distance, transport estimation, and net return calculation '
            'into a single, easy-to-use decision-support tool. Know your expected profit before leaving your farm.',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
