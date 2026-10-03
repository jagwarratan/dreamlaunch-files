import 'package:flutter/material.dart';
import '../../core/responsive/responsive.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../main.dart';
import '../../widgets/profile/app_preferences_card.dart';
import '../../widgets/profile/edit_profile_modal.dart';
import '../../widgets/profile/farmer_profile_card.dart';
import '../../widgets/profile/personal_details_card.dart';
import '../../widgets/profile/profile_header.dart';
import '../../widgets/profile/selling_preferences_card.dart';

/// Farmer Profile & Preferences Prototype Screen.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _farmerName = 'Demo Farmer';
  String _location = 'Indore, Madhya Pradesh';
  String _preferredCrop = 'Wheat';
  double _defaultQuantity = 10.0;
  double _preferredRadius = 50.0;
  String _selectedLanguage = 'English';

  void _showEditModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => EditProfileModal(
        currentName: _farmerName,
        currentLocation: _location,
        currentCrop: _preferredCrop,
        currentQuantity: _defaultQuantity,
        currentRadius: _preferredRadius,
        onSave: ({
          required String name,
          required String location,
          required String crop,
          required double quantity,
          required double radius,
        }) {
          setState(() {
            _farmerName = name;
            _location = location;
            _preferredCrop = crop;
            _defaultQuantity = quantity;
            _preferredRadius = radius;
          });
        },
      ),
    );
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
          // 1. Header
          const ProfileHeader(),
          const SizedBox(height: AppSpacing.lg16),

          // 2. Farmer Profile Summary Card
          FarmerProfileCard(
            farmerName: _farmerName,
            location: _location,
            onEdit: _showEditModal,
          ),
          const SizedBox(height: AppSpacing.lg16),

          // 3. Responsive Details & Preferences Sections
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 992;

              if (isDesktop) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: PersonalDetailsCard(
                            farmerName: _farmerName,
                            location: _location,
                            preferredCrop: _preferredCrop,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.lg16),
                        Expanded(
                          child: SellingPreferencesCard(
                            preferredCrop: _preferredCrop,
                            defaultQuantityQtl: _defaultQuantity,
                            preferredRadiusKm: _preferredRadius,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg16),
                    AppPreferencesCard(
                      themeModeNotifier: themeModeNotifier,
                      selectedLanguage: _selectedLanguage,
                      onLanguageChanged: (lang) =>
                          setState(() => _selectedLanguage = lang),
                    ),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PersonalDetailsCard(
                      farmerName: _farmerName,
                      location: _location,
                      preferredCrop: _preferredCrop,
                    ),
                    const SizedBox(height: AppSpacing.lg16),
                    SellingPreferencesCard(
                      preferredCrop: _preferredCrop,
                      defaultQuantityQtl: _defaultQuantity,
                      preferredRadiusKm: _preferredRadius,
                    ),
                    const SizedBox(height: AppSpacing.lg16),
                    AppPreferencesCard(
                      themeModeNotifier: themeModeNotifier,
                      selectedLanguage: _selectedLanguage,
                      onLanguageChanged: (lang) =>
                          setState(() => _selectedLanguage = lang),
                    ),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: AppSpacing.lg16),

          // 4. Prototype Disclosure Footer
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md12),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurfaceVariant
                  : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(AppSpacing.md12),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: isDark ? AppColors.darkTextMuted : AppColors.textMuted,
                ),
                const SizedBox(width: AppSpacing.xs4),
                Expanded(
                  child: Text(
                    'Prototype • Demo Profile. Account data and preferences are managed locally in screen state for SIH presentation purposes.',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      color: isDark
                          ? AppColors.darkTextMuted
                          : AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl32),
        ],
      ),
    );
  }
}
