import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// App logo widget with accessibility-first design for SilverCare+
/// Implements high contrast and scalable branding for senior users
class AppLogoWidget extends StatelessWidget {
  /// Whether to show the app name text below the logo
  final bool showAppName;

  /// Custom logo size (optional)
  final double? logoSize;

  /// Custom text color (optional)
  final Color? textColor;

  const AppLogoWidget({
    super.key,
    this.showAppName = true,
    this.logoSize,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveTextColor = textColor ?? theme.colorScheme.onSurface;
    final effectiveLogoSize = logoSize ?? 20.w;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // App Logo with medical cross design
        Container(
          width: effectiveLogoSize,
          height: effectiveLogoSize,
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.primaryColor,
            borderRadius: BorderRadius.circular(3.w),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                offset: Offset(0, 1.h),
                blurRadius: 2.w,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Medical cross icon
              CustomIconWidget(
                iconName: 'medical_services',
                color: Colors.white,
                size: effectiveLogoSize * 0.4,
              ),
              // Heart accent for care theme
              Positioned(
                top: effectiveLogoSize * 0.15,
                right: effectiveLogoSize * 0.15,
                child: Container(
                  width: effectiveLogoSize * 0.2,
                  height: effectiveLogoSize * 0.2,
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.tertiary,
                    borderRadius:
                        BorderRadius.circular(effectiveLogoSize * 0.1),
                  ),
                  child: CustomIconWidget(
                    iconName: 'favorite',
                    color: Colors.white,
                    size: effectiveLogoSize * 0.12,
                  ),
                ),
              ),
            ],
          ),
        ),

        if (showAppName) ...[
          SizedBox(height: 2.h),

          // App name with senior-friendly typography
          Text(
            'SilverCare+',
            style: GoogleFonts.inter(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: effectiveTextColor,
              letterSpacing: 0.5,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          // Tagline
          Text(
            'Your Health Companion',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: effectiveTextColor.withValues(alpha: 0.7),
              letterSpacing: 0.3,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
