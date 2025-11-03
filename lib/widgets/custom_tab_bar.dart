import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Tab Bar implementing healthcare-focused design
/// Optimized for clear navigation and senior-friendly interaction
class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  /// List of tab labels
  final List<String> tabs;

  /// Tab controller for managing tab state
  final TabController controller;

  /// Callback when tab is tapped
  final ValueChanged<int>? onTap;

  /// Tab bar variant for different contexts
  final CustomTabBarVariant variant;

  /// Whether tabs are scrollable
  final bool isScrollable;

  /// Custom indicator color
  final Color? indicatorColor;

  /// Custom label colors
  final Color? labelColor;
  final Color? unselectedLabelColor;

  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.controller,
    this.onTap,
    this.variant = CustomTabBarVariant.primary,
    this.isScrollable = false,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine colors based on variant
    Color effectiveIndicatorColor;
    Color effectiveLabelColor;
    Color effectiveUnselectedLabelColor;
    Color backgroundColor;

    switch (variant) {
      case CustomTabBarVariant.primary:
        effectiveIndicatorColor = indicatorColor ?? const Color(0xFF2B5CE6);
        effectiveLabelColor = labelColor ?? const Color(0xFF2B5CE6);
        effectiveUnselectedLabelColor =
            unselectedLabelColor ?? const Color(0xFF6C757D);
        backgroundColor = colorScheme.surface;
        break;
      case CustomTabBarVariant.secondary:
        effectiveIndicatorColor = indicatorColor ?? const Color(0xFF00A86B);
        effectiveLabelColor = labelColor ?? const Color(0xFF00A86B);
        effectiveUnselectedLabelColor =
            unselectedLabelColor ?? const Color(0xFF6C757D);
        backgroundColor = colorScheme.surface;
        break;
      case CustomTabBarVariant.minimal:
        effectiveIndicatorColor = indicatorColor ?? Colors.transparent;
        effectiveLabelColor = labelColor ?? colorScheme.onSurface;
        effectiveUnselectedLabelColor =
            unselectedLabelColor ?? const Color(0xFF6C757D);
        backgroundColor = Colors.transparent;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: variant != CustomTabBarVariant.minimal
            ? Border(
                bottom: BorderSide(
                  color: const Color(0xFFE9ECEF),
                  width: 1.0,
                ),
              )
            : null,
      ),
      child: TabBar(
        controller: controller,
        tabs: tabs.map((tab) => _buildTab(tab)).toList(),
        onTap: onTap,
        isScrollable: isScrollable,
        indicatorColor: effectiveIndicatorColor,
        indicatorWeight: 3.0,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: effectiveLabelColor,
        unselectedLabelColor: effectiveUnselectedLabelColor,
        labelStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.15,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.15,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        splashFactory: InkRipple.splashFactory,
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return effectiveLabelColor.withValues(alpha: 0.1);
          }
          if (states.contains(WidgetState.hovered)) {
            return effectiveLabelColor.withValues(alpha: 0.05);
          }
          return null;
        }),
      ),
    );
  }

  /// Build individual tab with enhanced accessibility
  Widget _buildTab(String label) {
    return Tab(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// Variants for different tab bar contexts
enum CustomTabBarVariant {
  /// Standard tab bar with medical blue indicator
  primary,

  /// Tab bar with health green indicator
  secondary,

  /// Minimal tab bar without background or indicator
  minimal,
}

/// Custom Tab Bar View for healthcare content sections
class CustomTabBarView extends StatelessWidget {
  /// Tab controller for managing tab state
  final TabController controller;

  /// List of widgets to display in each tab
  final List<Widget> children;

  /// Physics for tab view scrolling
  final ScrollPhysics? physics;

  const CustomTabBarView({
    super.key,
    required this.controller,
    required this.children,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: controller,
      physics: physics ?? const ClampingScrollPhysics(),
      children: children.map((child) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: child,
        );
      }).toList(),
    );
  }
}
