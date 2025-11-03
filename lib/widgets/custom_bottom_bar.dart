import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Bottom Navigation Bar implementing healthcare-focused design
/// Optimized for senior users with larger touch targets and clear visual hierarchy
class CustomBottomBar extends StatelessWidget {
  /// Current selected index
  final int currentIndex;

  /// Callback when item is tapped
  final ValueChanged<int> onTap;

  /// Bottom bar variant for different contexts
  final CustomBottomBarVariant variant;

  /// Whether to show labels
  final bool showLabels;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.variant = CustomBottomBarVariant.primary,
    this.showLabels = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Define navigation items with healthcare-focused routes
    final items = _getNavigationItems();

    // Determine colors based on variant
    Color backgroundColor;
    Color selectedItemColor;
    Color unselectedItemColor;

    switch (variant) {
      case CustomBottomBarVariant.primary:
        backgroundColor = colorScheme.surface;
        selectedItemColor = const Color(0xFF2B5CE6); // Medical blue
        unselectedItemColor = const Color(0xFF6C757D); // Medium gray
        break;
      case CustomBottomBarVariant.elevated:
        backgroundColor = colorScheme.surface;
        selectedItemColor = const Color(0xFF2B5CE6);
        unselectedItemColor = const Color(0xFF6C757D);
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        boxShadow: variant == CustomBottomBarVariant.elevated
            ? [
                BoxShadow(
                  color: theme.brightness == Brightness.light
                      ? const Color(0x14000000)
                      : const Color(0x14FFFFFF),
                  offset: const Offset(0, -2),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: SafeArea(
        child: Container(
          height: 72, // Increased height for better accessibility
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = index == currentIndex;

              return _buildNavigationItem(
                context,
                item,
                index,
                isSelected,
                selectedItemColor,
                unselectedItemColor,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// Build individual navigation item with enhanced touch targets
  Widget _buildNavigationItem(
    BuildContext context,
    _NavigationItem item,
    int index,
    bool isSelected,
    Color selectedColor,
    Color unselectedColor,
  ) {
    final color = isSelected ? selectedColor : unselectedColor;

    return Expanded(
      child: InkWell(
        onTap: () {
          onTap(index);
          _navigateToRoute(context, item.route);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon with selection indicator
              Container(
                padding: const EdgeInsets.all(6),
                decoration: isSelected
                    ? BoxDecoration(
                        color: selectedColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      )
                    : null,
                child: Icon(
                  isSelected ? item.selectedIcon : item.icon,
                  color: color,
                  size: 24,
                ),
              ),

              const SizedBox(height: 4),

              // Label with accessibility considerations
              if (showLabels)
                Text(
                  item.label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: color,
                    letterSpacing: 0.4,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Get navigation items for healthcare application
  List<_NavigationItem> _getNavigationItems() {
    return [
      _NavigationItem(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        label: 'Home',
        route: '/home-dashboard',
      ),
      _NavigationItem(
        icon: Icons.medication_outlined,
        selectedIcon: Icons.medication_rounded,
        label: 'Medications',
        route: '/medication-reminders',
      ),
      _NavigationItem(
        icon: Icons.trending_up_outlined,
        selectedIcon: Icons.trending_up_rounded,
        label: 'Health Trends',
        route: '/health-trends',
      ),
      _NavigationItem(
        icon: Icons.emergency_outlined,
        selectedIcon: Icons.emergency_rounded,
        label: 'SOS',
        route: '/sos-emergency',
      ),
    ];
  }

  /// Navigate to the specified route
  void _navigateToRoute(BuildContext context, String route) {
    // Only navigate if not already on the target route
    final currentRoute = ModalRoute.of(context)?.settings.name;
    if (currentRoute != route) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        route,
        (route) => false, // Remove all previous routes for clean navigation
      );
    }
  }
}

/// Navigation item data class
class _NavigationItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String route;

  const _NavigationItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.route,
  });
}

/// Variants for different bottom bar contexts
enum CustomBottomBarVariant {
  /// Standard bottom bar
  primary,

  /// Bottom bar with elevated shadow
  elevated,
}
