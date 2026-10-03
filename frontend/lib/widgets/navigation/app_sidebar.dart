import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../core/navigation/nav_destination.dart';
import '../app_chip.dart';

/// MandiMitra — Desktop / Web Left Navigation Sidebar
/// Theme-aware sidebar displaying brand logo identity, navigation destinations, and active/hover states.
class AppSidebar extends StatelessWidget {
  final NavDestination currentDestination;
  final ValueChanged<NavDestination> onDestinationSelected;

  const AppSidebar({
    super.key,
    required this.currentDestination,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          right: BorderSide(color: colorScheme.outline, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── App Brand Header ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl24),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/mandimitra_logo.png',
                  height: 36,
                  width: 36,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: AppSpacing.md12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppConstants.appName,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.primary,
                        ),
                      ),
                      Text(
                        'Farmer Market Platform',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          const SizedBox(height: AppSpacing.md12),

          // ── Navigation Items List ─────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md12),
              itemCount: NavDestination.primaryDestinations.length,
              itemBuilder: (context, index) {
                final dest = NavDestination.primaryDestinations[index];
                final isSelected = currentDestination == dest;

                return _SidebarTile(
                  destination: dest,
                  isSelected: isSelected,
                  onTap: () => onDestinationSelected(dest),
                );
              },
            ),
          ),

          // ── Sidebar Footer / Demo Mode Badge ──────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg16),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md12),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: AppRadius.borderMD,
                border: Border.all(color: colorScheme.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppChip.verified(label: 'SIH 2026'),
                      const Spacer(),
                      Text(
                        'v${AppConstants.appVersion}',
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs4),
                  Text(
                    AppConstants.appDataMode,
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarTile extends StatefulWidget {
  final NavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarTile({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SidebarTile> createState() => _SidebarTileState();
}

class _SidebarTileState extends State<_SidebarTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.isSelected;
    final isHovering = _isHovered && !isSelected;
    final colorScheme = Theme.of(context).colorScheme;

    final tileColor = isSelected
        ? colorScheme.primaryContainer
        : (isHovering ? colorScheme.surfaceContainerHighest : Colors.transparent);

    final textColor = isSelected
        ? colorScheme.primary
        : (isHovering ? colorScheme.onSurface : colorScheme.onSurfaceVariant);

    final iconColor = isSelected ? colorScheme.primary : textColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs4),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: AppRadius.borderMD,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg16,
              vertical: AppSpacing.md12,
            ),
            decoration: BoxDecoration(
              color: tileColor,
              borderRadius: AppRadius.borderMD,
              border: Border.all(
                color: isSelected
                    ? colorScheme.primary.withValues(alpha: 0.3)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isSelected
                      ? widget.destination.activeIcon
                      : widget.destination.icon,
                  color: iconColor,
                  size: 22,
                ),
                const SizedBox(width: AppSpacing.md12),
                Text(
                  widget.destination.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: textColor,
                  ),
                ),
                if (isSelected) ...[
                  const Spacer(),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
