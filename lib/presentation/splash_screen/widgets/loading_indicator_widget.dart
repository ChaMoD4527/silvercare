import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Loading indicator widget with haptic feedback for accessibility
/// Provides visual and tactile feedback during app initialization
class LoadingIndicatorWidget extends StatefulWidget {
  /// Loading progress value (0.0 to 1.0)
  final double progress;

  /// Loading message to display
  final String message;

  /// Whether to show haptic feedback
  final bool enableHapticFeedback;

  const LoadingIndicatorWidget({
    super.key,
    required this.progress,
    required this.message,
    this.enableHapticFeedback = true,
  });

  @override
  State<LoadingIndicatorWidget> createState() => _LoadingIndicatorWidgetState();
}

class _LoadingIndicatorWidgetState extends State<LoadingIndicatorWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;
  double _previousProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(LoadingIndicatorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Provide haptic feedback on progress milestones
    if (widget.enableHapticFeedback &&
        widget.progress > _previousProgress &&
        widget.progress >= 0.25 &&
        _previousProgress < 0.25) {
      HapticFeedback.lightImpact();
    }

    if (widget.enableHapticFeedback &&
        widget.progress > _previousProgress &&
        widget.progress >= 0.75 &&
        _previousProgress < 0.75) {
      HapticFeedback.mediumImpact();
    }

    _previousProgress = widget.progress;
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Animated loading indicator
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value,
              child: Container(
                width: 15.w,
                height: 15.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    Container(
                      width: 12.w,
                      height: 12.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.surface,
                        border: Border.all(
                          color: AppTheme.lightTheme.primaryColor
                              .withValues(alpha: 0.2),
                          width: 0.5.w,
                        ),
                      ),
                    ),

                    // Progress indicator
                    SizedBox(
                      width: 10.w,
                      height: 10.w,
                      child: CircularProgressIndicator(
                        value: widget.progress,
                        strokeWidth: 0.8.w,
                        backgroundColor: AppTheme.lightTheme.primaryColor
                            .withValues(alpha: 0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.lightTheme.primaryColor,
                        ),
                      ),
                    ),

                    // Medical cross icon in center
                    CustomIconWidget(
                      iconName: 'medical_services',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 4.w,
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        SizedBox(height: 3.h),

        // Loading message with accessibility
        Semantics(
          label: 'Loading: ${widget.message}',
          child: Text(
            widget.message,
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              letterSpacing: 0.3,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        SizedBox(height: 1.h),

        // Progress percentage
        Text(
          '${(widget.progress * 100).round()}%',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppTheme.lightTheme.primaryColor,
            letterSpacing: 0.2,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
