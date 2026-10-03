import 'package:flutter/widgets.dart';
import '../constants/app_constants.dart';

/// MandiMitra — Responsive helper
///
/// Usage:
/// ```dart
/// if (Responsive.isMobile(context)) { ... }
///
/// Responsive.value(context, mobile: 1, tablet: 2, desktop: 3)
/// ```
class Responsive {
  Responsive._();

  static double _width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static bool isMobile(BuildContext context) =>
      _width(context) < AppConstants.mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      _width(context) >= AppConstants.mobileBreakpoint &&
      _width(context) < AppConstants.tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      _width(context) >= AppConstants.tabletBreakpoint;

  static bool isWideDesktop(BuildContext context) =>
      _width(context) >= AppConstants.desktopBreakpoint;

  /// Returns a value based on the current screen size.
  /// Falls back: desktop → tablet → mobile if specific values are not supplied.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Returns the appropriate horizontal screen padding.
  static double screenPadding(BuildContext context) => value(
        context,
        mobile: AppConstants.screenPadding,
        tablet: AppConstants.screenPaddingDesktop,
        desktop: AppConstants.screenPaddingDesktop,
      );

  /// Returns the number of grid columns appropriate for the screen size.
  static int gridColumns(BuildContext context) =>
      value(context, mobile: 1, tablet: 2, desktop: 3);
}
