import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/responsive/responsive.dart';
import '../../core/navigation/nav_destination.dart';
import '../app_chip.dart';

/// MandiMitra — Application Top Bar Header
/// Displays current screen title, responsive branding logo, status badge, notification icon, and theme switcher dropdown.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final NavDestination currentDestination;
  final ValueNotifier<ThemeMode> themeModeNotifier;

  const AppHeader({
    super.key,
    required this.currentDestination,
    required this.themeModeNotifier,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  IconData _getThemeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode_outlined;
      case ThemeMode.dark:
        return Icons.dark_mode_outlined;
      case ThemeMode.system:
        return Icons.brightness_auto_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.screenPadding(context),
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: colorScheme.outline, width: 1),
        ),
      ),
      child: Row(
        children: [
          // On mobile/tablet without sidebar, display official MandiMitra logo branding
          if (!isDesktop) ...[
            Image.asset(
              'assets/images/mandimitra_logo.png',
              height: 26,
              width: 26,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: AppSpacing.xs4),
            Text(
              AppConstants.appName,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: AppSpacing.xs4),
            Text('•', style: TextStyle(color: colorScheme.onSurfaceVariant)),
            const SizedBox(width: AppSpacing.xs4),
          ],

          // Current Screen Title (Expanded to prevent horizontal overflow on small mobile screens)
          Expanded(
            child: Text(
              currentDestination.label,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),

          // Status Badge / Actions
          if (isDesktop) ...[
            AppChip.verified(label: 'Demo Mode'),
            const SizedBox(width: AppSpacing.md12),
          ],

          const SizedBox(width: AppSpacing.md12),

          // Theme Switcher Dropdown Menu
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeModeNotifier,
            builder: (context, currentMode, _) {
              return PopupMenuButton<ThemeMode>(
                initialValue: currentMode,
                tooltip: 'Switch Theme (Light / Dark / System)',
                icon: Icon(
                  _getThemeIcon(currentMode),
                  size: 20,
                  color: colorScheme.onSurface,
                ),
                onSelected: (mode) {
                  themeModeNotifier.value = mode;
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Row(
                      children: [
                        const Icon(Icons.light_mode_outlined, size: 18),
                        const SizedBox(width: AppSpacing.md12),
                        const Text('Light'),
                        const Spacer(),
                        if (currentMode == ThemeMode.light)
                          Icon(Icons.check, size: 16, color: colorScheme.primary),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: Row(
                      children: [
                        const Icon(Icons.dark_mode_outlined, size: 18),
                        const SizedBox(width: AppSpacing.md12),
                        const Text('Dark'),
                        const Spacer(),
                        if (currentMode == ThemeMode.dark)
                          Icon(Icons.check, size: 16, color: colorScheme.primary),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Row(
                      children: [
                        const Icon(Icons.brightness_auto_outlined, size: 18),
                        const SizedBox(width: AppSpacing.md12),
                        const Text('System default'),
                        const Spacer(),
                        if (currentMode == ThemeMode.system)
                          Icon(Icons.check, size: 16, color: colorScheme.primary),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_none, size: 20, color: colorScheme.onSurface),
            tooltip: 'Notifications',
          ),
        ],
      ),
    );
  }
}
