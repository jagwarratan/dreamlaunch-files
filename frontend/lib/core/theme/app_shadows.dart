import 'package:flutter/material.dart';

/// MandiMitra — Elevation & Shadow System
/// Restrained, modern, web-safe shadows. Avoids heavy noisy drop shadows.
class AppShadows {
  AppShadows._();

  /// Subtle flat card border shadow
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  /// Subtle hover card shadow for Web/Desktop
  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: Color(0x0C000000),
      blurRadius: 12,
      offset: Offset(0, 6),
    ),
  ];

  /// Dropdown menu & popup shadow
  static const List<BoxShadow> menu = [
    BoxShadow(
      color: Color(0x10000000),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  /// Modal dialog & floating banner shadow
  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x18000000),
      blurRadius: 24,
      offset: Offset(0, 12),
    ),
  ];
}
