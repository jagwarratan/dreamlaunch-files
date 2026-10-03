import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/responsive/responsive.dart';
import '../../services/calculation_service.dart';
import '../app_card.dart';
import '../app_chip.dart';

/// MandiMitra — Quick Market Check Interactive Panel (Section 2)
/// Allows farmers to simulate a quick market calculation directly on the Home page.
class QuickMarketCheckSection extends StatefulWidget {
  final VoidCallback? onFindBestMarketTap;

  const QuickMarketCheckSection({
    super.key,
    this.onFindBestMarketTap,
  });

  @override
  State<QuickMarketCheckSection> createState() => _QuickMarketCheckSectionState();
}

class _QuickMarketCheckSectionState extends State<QuickMarketCheckSection> {
  String _selectedCrop = 'Wheat';
  double _quantityQtl = 10.0;
  String _selectedLocation = 'Indore';
  bool _hasCalculated = false;

  final List<String> _crops = const ['Wheat', 'Tomato', 'Potato', 'Mustard', 'Soybean'];
  final List<String> _locations = const ['Indore', 'Bhopal', 'Ujjain', 'Dewas', 'Karnal'];

  void _onCalculate() {
    setState(() {
      _hasCalculated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDesktop = Responsive.isDesktop(context);

    // Compute demo calculation using existing CalculationService
    final est = CalculationService.calculate(
      modalPrice: _selectedCrop == 'Mustard'
          ? 5400
          : (_selectedCrop == 'Tomato' ? 3200 : 2450),
      quantityQtl: _quantityQtl,
      distanceKm: _selectedLocation == 'Indore' ? 22 : 45,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Quick Market Check',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md12),
              AppChip(
                label: 'Interactive Demo',
                style: AppChipStyle.accent,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs4),
          Text(
            'Simulate your estimated return across nearby markets in seconds',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.xl24),

          AppCard(
            backgroundColor: colorScheme.surfaceContainerHighest,
            borderColor: colorScheme.primary.withValues(alpha: 0.3),
            padding: const EdgeInsets.all(AppSpacing.xl24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Controls Layout
                isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(child: _buildCropDropdown(context)),
                          const SizedBox(width: AppSpacing.md12),
                          Expanded(child: _buildQuantityInput(context)),
                          const SizedBox(width: AppSpacing.md12),
                          Expanded(child: _buildLocationDropdown(context)),
                          const SizedBox(width: AppSpacing.md12),
                          ElevatedButton.icon(
                            onPressed: _onCalculate,
                            icon: const Icon(Icons.search, size: 20),
                            label: const Text('Find Best Market'),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildCropDropdown(context),
                          const SizedBox(height: AppSpacing.md12),
                          _buildQuantityInput(context),
                          const SizedBox(height: AppSpacing.md12),
                          _buildLocationDropdown(context),
                          const SizedBox(height: AppSpacing.lg16),
                          ElevatedButton.icon(
                            onPressed: _onCalculate,
                            icon: const Icon(Icons.search, size: 20),
                            label: const Text('Find Best Market'),
                          ),
                        ],
                      ),

                // Demo Calculation Result Panel
                if (_hasCalculated) ...[
                  const SizedBox(height: AppSpacing.xl24),
                  const Divider(),
                  const SizedBox(height: AppSpacing.lg16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.lg16),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: AppRadius.borderMD,
                      border: Border.all(color: colorScheme.primary.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm8),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: AppRadius.borderMD,
                          ),
                          child: Icon(Icons.stars, color: colorScheme.primary, size: 28),
                        ),
                        const SizedBox(width: AppSpacing.lg16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Recommended Market: $_selectedLocation APMC Mandi',
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs4),
                              Text(
                                '$_selectedCrop (${_quantityQtl.toInt()} Qtl) • Gross: ₹${est.grossReturn.toInt()} • Transport Est: −₹${est.transportCost.toInt()}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'EST. NET RETURN',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '₹${est.netReturn.toInt()}',
                              style: textTheme.titleLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCropDropdown(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Crop', style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: AppSpacing.xs4),
        DropdownButtonFormField<String>(
          initialValue: _selectedCrop,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md12, vertical: AppSpacing.sm8),
          ),
          dropdownColor: colorScheme.surface,
          items: _crops.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
          onChanged: (val) {
            if (val != null) setState(() => _selectedCrop = val);
          },
        ),
      ],
    );
  }

  Widget _buildQuantityInput(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quantity (Quintals)', style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: AppSpacing.xs4),
        TextFormField(
          initialValue: _quantityQtl.toInt().toString(),
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            suffixText: 'Qtl',
            contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md12, vertical: AppSpacing.sm8),
          ),
          onChanged: (val) {
            final parsed = double.tryParse(val);
            if (parsed != null && parsed > 0) {
              setState(() => _quantityQtl = parsed);
            }
          },
        ),
      ],
    );
  }

  Widget _buildLocationDropdown(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Farm Location', style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: AppSpacing.xs4),
        DropdownButtonFormField<String>(
          initialValue: _selectedLocation,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md12, vertical: AppSpacing.sm8),
          ),
          dropdownColor: colorScheme.surface,
          items: _locations.map((loc) => DropdownMenuItem(value: loc, child: Text(loc))).toList(),
          onChanged: (val) {
            if (val != null) setState(() => _selectedLocation = val);
          },
        ),
      ],
    );
  }
}
