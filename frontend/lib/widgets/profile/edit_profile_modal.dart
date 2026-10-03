import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Modal bottom sheet allowing editing of local demo farmer profile parameters.
class EditProfileModal extends StatefulWidget {
  final String currentName;
  final String currentLocation;
  final String currentCrop;
  final double currentQuantity;
  final double currentRadius;
  final Function({
    required String name,
    required String location,
    required String crop,
    required double quantity,
    required double radius,
  }) onSave;

  const EditProfileModal({
    super.key,
    required this.currentName,
    required this.currentLocation,
    required this.currentCrop,
    required this.currentQuantity,
    required this.currentRadius,
    required this.onSave,
  });

  @override
  State<EditProfileModal> createState() => _EditProfileModalState();
}

class _EditProfileModalState extends State<EditProfileModal> {
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _quantityController;
  late String _selectedCrop;
  late double _radius;

  static const List<String> _crops = [
    'Wheat',
    'Rice',
    'Tomato',
    'Potato',
    'Onion',
    'Mustard',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _locationController = TextEditingController(text: widget.currentLocation);
    _quantityController = TextEditingController(
      text: widget.currentQuantity.toStringAsFixed(0),
    );
    _selectedCrop = widget.currentCrop;
    _radius = widget.currentRadius;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final location = _locationController.text.trim();
    final qty = double.tryParse(_quantityController.text.trim()) ?? 10.0;

    if (name.isEmpty || location.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all profile fields.')),
      );
      return;
    }

    widget.onSave(
      name: name,
      location: location,
      crop: _selectedCrop,
      quantity: qty > 0 ? qty : 10.0,
      radius: _radius,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSpacing.md12),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Edit Farmer Profile',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs4),
            Text(
              'Update your local demo profile and search preferences.',
              style: textTheme.bodySmall?.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),
            const Divider(),
            const SizedBox(height: AppSpacing.sm8),

            // Farmer Name Field
            TextFormField(
              controller: _nameController,
              decoration: _inputDecoration(isDark, textTheme, label: 'Farmer Name', icon: Icons.person_outline),
              style: textTheme.bodyMedium?.copyWith(
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),

            // Location Field
            TextFormField(
              controller: _locationController,
              decoration: _inputDecoration(isDark, textTheme, label: 'Location', icon: Icons.location_on_outlined),
              style: textTheme.bodyMedium?.copyWith(
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.md12),

            // Preferred Crop Dropdown & Quantity Row
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedCrop,
                    isExpanded: true,
                    decoration: _inputDecoration(isDark, textTheme, label: 'Preferred Crop', icon: Icons.grass_outlined),
                    dropdownColor: isDark ? AppColors.darkSurface : AppColors.surface,
                    items: _crops.map((c) {
                      return DropdownMenuItem<String>(
                        value: c,
                        child: Text(
                          c,
                          style: textTheme.bodySmall?.copyWith(
                            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedCrop = val);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: TextFormField(
                    controller: _quantityController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                    ],
                    decoration: _inputDecoration(
                      isDark,
                      textTheme,
                      label: 'Default Quantity',
                      icon: Icons.scale_outlined,
                      suffixText: 'Qtl',
                    ),
                    style: textTheme.bodyMedium?.copyWith(
                      color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md12),

            // Radius Slider
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Preferred Mandi Radius',
                  style: textTheme.bodySmall?.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                  ),
                ),
                Text(
                  '${_radius.toStringAsFixed(0)} km',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.darkPrimary : AppColors.primary,
                  ),
                ),
              ],
            ),
            Slider(
              value: _radius,
              min: 10,
              max: 150,
              divisions: 14,
              label: '${_radius.toStringAsFixed(0)} km',
              activeColor: isDark ? AppColors.darkPrimary : AppColors.primary,
              onChanged: (val) => setState(() => _radius = val),
            ),

            const SizedBox(height: AppSpacing.md12),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? AppColors.darkPrimary : AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.xs4),
                  ),
                ),
                child: const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    bool isDark,
    TextTheme textTheme, {
    required String label,
    required IconData icon,
    String? suffixText,
  }) {
    return InputDecoration(
      labelText: label,
      suffixText: suffixText,
      prefixIcon: Icon(
        icon,
        size: 18,
        color: isDark ? AppColors.darkPrimary : AppColors.primary,
      ),
      filled: true,
      fillColor: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm8,
        vertical: AppSpacing.xs4,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.xs4),
        borderSide: BorderSide(
          color: isDark ? AppColors.darkBorder : AppColors.border,
        ),
      ),
    );
  }
}
