import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/app_card.dart';

/// Data class holding parameters for a market check search.
class MarketCheckQuery {
  final String crop;
  final double quantityQtl;
  final String location;

  const MarketCheckQuery({
    required this.crop,
    required this.quantityQtl,
    required this.location,
  });
}

/// Primary Market Check Form Card widget.
class MarketCheckCard extends StatefulWidget {
  final Function(MarketCheckQuery query) onSearch;
  final MarketCheckQuery initialQuery;

  const MarketCheckCard({
    super.key,
    required this.onSearch,
    this.initialQuery = const MarketCheckQuery(
      crop: 'Wheat',
      quantityQtl: 10.0,
      location: 'Indore',
    ),
  });

  @override
  State<MarketCheckCard> createState() => _MarketCheckCardState();
}

class _MarketCheckCardState extends State<MarketCheckCard> {
  final _formKey = GlobalKey<FormState>();
  late String _selectedCrop;
  late String _selectedLocation;
  late TextEditingController _quantityController;
  String? _quantityError;

  static const List<Map<String, String>> _crops = [
    {'name': 'Wheat', 'emoji': '🌾', 'nameHindi': 'गेहूं'},
    {'name': 'Rice', 'emoji': '🍚', 'nameHindi': 'चावल'},
    {'name': 'Tomato', 'emoji': '🍅', 'nameHindi': 'टमाटर'},
    {'name': 'Potato', 'emoji': '🥔', 'nameHindi': 'आलू'},
    {'name': 'Onion', 'emoji': '🧅', 'nameHindi': 'प्याज'},
    {'name': 'Mustard', 'emoji': '🌼', 'nameHindi': 'सरसों'},
  ];

  static const List<String> _locations = [
    'Indore',
    'Dewas',
    'Ujjain',
    'Delhi',
  ];

  @override
  void initState() {
    super.initState();
    _selectedCrop = widget.initialQuery.crop;
    _selectedLocation = widget.initialQuery.location;
    _quantityController = TextEditingController(
      text: widget.initialQuery.quantityQtl.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  void _submit() {
    final qtyText = _quantityController.text.trim();
    final qty = double.tryParse(qtyText);

    if (qty == null || qty <= 0) {
      setState(() {
        _quantityError = 'Please enter a valid positive quantity';
      });
      return;
    }

    setState(() {
      _quantityError = null;
    });

    widget.onSearch(
      MarketCheckQuery(
        crop: _selectedCrop,
        quantityQtl: qty,
        location: _selectedLocation,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xs4),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkPrimaryContainer
                        : AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.travel_explore,
                    color: isDark ? AppColors.darkPrimary : AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Check Your Market',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Enter your crop, quantity and location to explore nearby mandi opportunities.',
                        style: textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md12),
            const Divider(height: 1),
            const SizedBox(height: AppSpacing.md12),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 550;
                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildCropDropdown(isDark, textTheme)),
                      const SizedBox(width: AppSpacing.md12),
                      Expanded(child: _buildQuantityInput(isDark, textTheme)),
                      const SizedBox(width: AppSpacing.md12),
                      Expanded(child: _buildLocationDropdown(isDark, textTheme)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildCropDropdown(isDark, textTheme),
                      const SizedBox(height: AppSpacing.md12),
                      _buildQuantityInput(isDark, textTheme),
                      const SizedBox(height: AppSpacing.md12),
                      _buildLocationDropdown(isDark, textTheme),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: AppSpacing.lg16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? AppColors.darkPrimary
                      : AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.xs4),
                  ),
                ),
                icon: const Icon(Icons.search_rounded, size: 20),
                label: Text(
                  'Find Nearby Mandis',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCropDropdown(bool isDark, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What are you selling?',
          style: textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs4),
        DropdownButtonFormField<String>(
          initialValue: _selectedCrop,
          isExpanded: true,
          decoration: _inputDecoration(isDark, textTheme, icon: Icons.grass),
          dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
          items: _crops.map((c) {
            return DropdownMenuItem<String>(
              value: c['name'],
              child: Row(
                children: [
                  Text(c['emoji']!, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: AppSpacing.xs4),
                  Expanded(
                    child: Text(
                      '${c['name']} (${c['nameHindi']})',
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() {
                _selectedCrop = val;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildQuantityInput(bool isDark, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How much?',
          style: textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs4),
        TextFormField(
          controller: _quantityController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
          ],
          decoration: _inputDecoration(
            isDark,
            textTheme,
            icon: Icons.scale_outlined,
            suffixText: 'Quintal',
            errorText: _quantityError,
          ),
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
          onChanged: (_) {
            if (_quantityError != null) {
              setState(() {
                _quantityError = null;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildLocationDropdown(bool isDark, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your location',
          style: textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs4),
        DropdownButtonFormField<String>(
          initialValue: _selectedLocation,
          isExpanded: true,
          decoration: _inputDecoration(isDark, textTheme, icon: Icons.location_on_outlined),
          dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
          items: _locations.map((loc) {
            return DropdownMenuItem<String>(
              value: loc,
              child: Text(
                loc,
                style: textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                ),
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() {
                _selectedLocation = val;
              });
            }
          },
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(
    bool isDark,
    TextTheme textTheme, {
    required IconData icon,
    String? suffixText,
    String? errorText,
  }) {
    return InputDecoration(
      prefixIcon: Icon(
        icon,
        size: 20,
        color: isDark ? AppColors.darkPrimary : AppColors.primary,
      ),
      suffixText: suffixText,
      suffixStyle: textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
      errorText: errorText,
      filled: true,
      fillColor: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm8,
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
    );
  }
}
