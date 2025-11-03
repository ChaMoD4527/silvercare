import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom AppBar widget implementing Accessible Medical Minimalism design
/// Optimized for healthcare applications with senior-friendly navigation
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// The title to display in the app bar
  final String title;

  /// Whether to show the back button (optional)
  final bool showBackButton;

  /// Custom leading widget (optional)
  final Widget? leading;

  /// List of action widgets (optional)
  final List<Widget>? actions;

  /// Whether to center the title
  final bool centerTitle;

  /// Custom background color (optional)
  final Color? backgroundColor;

  /// Custom text color (optional)
  final Color? textColor;

  /// App bar variant for different contexts
  final CustomAppBarVariant variant;

  /// Whether to show elevation shadow
  final bool showElevation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.textColor,
    this.variant = CustomAppBarVariant.primary,
    this.showElevation = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine colors based on variant
    Color effectiveBackgroundColor;
    Color effectiveTextColor;

    switch (variant) {
      case CustomAppBarVariant.primary:
        effectiveBackgroundColor = backgroundColor ?? colorScheme.surface;
        effectiveTextColor = textColor ?? colorScheme.onSurface;
        break;
      case CustomAppBarVariant.transparent:
        effectiveBackgroundColor = backgroundColor ?? Colors.transparent;
        effectiveTextColor = textColor ?? colorScheme.onSurface;
        break;
      case CustomAppBarVariant.emergency:
        effectiveBackgroundColor = backgroundColor ?? const Color(0xFFFF6B35);
        effectiveTextColor = textColor ?? Colors.white;
        break;
      case CustomAppBarVariant.success:
        effectiveBackgroundColor = backgroundColor ?? const Color(0xFF28A745);
        effectiveTextColor = textColor ?? Colors.white;
        break;
    }

    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: effectiveTextColor,
          letterSpacing: 0.15,
        ),
      ),
      centerTitle: centerTitle,
      backgroundColor: effectiveBackgroundColor,
      foregroundColor: effectiveTextColor,
      elevation: showElevation ? 2.0 : 0.0,
      shadowColor: theme.brightness == Brightness.light
          ? const Color(0x14000000)
          : const Color(0x14FFFFFF),
      leading: _buildLeading(context, effectiveTextColor),
      actions: _buildActions(context, effectiveTextColor),
      iconTheme: IconThemeData(
        color: effectiveTextColor,
        size: 24,
      ),
      toolbarHeight: 64, // Larger height for better accessibility
    );
  }

  /// Build the leading widget with accessibility considerations
  Widget? _buildLeading(BuildContext context, Color textColor) {
    if (leading != null) {
      return leading;
    }

    if (showBackButton && Navigator.of(context).canPop()) {
      return IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: textColor,
          size: 24,
        ),
        onPressed: () => Navigator.of(context).pop(),
        tooltip: 'Go back',
        padding: const EdgeInsets.all(12), // Larger touch target
      );
    }

    return null;
  }

  /// Build action widgets with consistent styling
  List<Widget>? _buildActions(BuildContext context, Color textColor) {
    if (actions == null) return null;

    return actions!.map((action) {
      if (action is IconButton) {
        return IconButton(
          icon: action.icon,
          onPressed: action.onPressed,
          tooltip: action.tooltip,
          color: textColor,
          padding: const EdgeInsets.all(12), // Larger touch target
        );
      }
      return action;
    }).toList();
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}

/// Variants for different app bar contexts
enum CustomAppBarVariant {
  /// Standard app bar for most screens
  primary,

  /// Transparent app bar for overlay contexts
  transparent,

  /// Emergency/alert context with warning colors
  emergency,

  /// Success context with positive colors
  success,
}
