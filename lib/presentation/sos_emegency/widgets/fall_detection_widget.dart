import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Fall detection status and manual trigger widget
class FallDetectionWidget extends StatefulWidget {
  final bool isConnected;
  final bool isEnabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback onManualTrigger;

  const FallDetectionWidget({
    super.key,
    required this.isConnected,
    required this.isEnabled,
    required this.onToggle,
    required this.onManualTrigger,
  });

  @override
  State<FallDetectionWidget> createState() => _FallDetectionWidgetState();
}

class _FallDetectionWidgetState extends State<FallDetectionWidget>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    if (widget.isConnected && widget.isEnabled) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(FallDetectionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isConnected && widget.isEnabled) {
      if (!_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
    } else {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _showFallDetectionInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'sensors',
              color: const Color(0xFF2B5CE6),
              size: 24.sp,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Fall Detection',
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fall detection uses your device sensors to automatically detect if you fall and can\'t get up.',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6C757D),
                height: 1.5,
              ),
            ),
            SizedBox(height: 2.h),
            _buildInfoItem(
              'automatic_mode',
              'Automatic Detection',
              'Sensors monitor for sudden impacts and unusual movement patterns',
            ),
            SizedBox(height: 1.h),
            _buildInfoItem(
              'timer',
              'Response Time',
              'If a fall is detected, you have 60 seconds to cancel before emergency services are contacted',
            ),
            SizedBox(height: 1.h),
            _buildInfoItem(
              'phone_in_talk',
              'Manual Trigger',
              'You can also manually trigger fall detection if you need help but can\'t reach the main SOS button',
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              HapticFeedback.lightImpact();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B5CE6),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Got it',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String iconName, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: const Color(0xFF00A86B),
          size: 20.sp,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              Text(
                description,
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF6C757D),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with info button
          Row(
            children: [
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: widget.isConnected && widget.isEnabled
                        ? _pulseAnimation.value
                        : 1.0,
                    child: CustomIconWidget(
                      iconName: 'sensors',
                      color: widget.isConnected && widget.isEnabled
                          ? const Color(0xFF00A86B)
                          : const Color(0xFF6C757D),
                      size: 24.sp,
                    ),
                  );
                },
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Fall Detection',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                    letterSpacing: 0.15,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _showFallDetectionInfo,
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B5CE6).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: 'info_outline',
                    color: const Color(0xFF2B5CE6),
                    size: 18.sp,
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              Switch(
                value: widget.isEnabled,
                onChanged: widget.isConnected ? widget.onToggle : null,
                activeThumbColor: const Color(0xFF00A86B),
                inactiveThumbColor: const Color(0xFF6C757D),
                inactiveTrackColor:
                    const Color(0xFF6C757D).withValues(alpha: 0.3),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Status indicator
          Row(
            children: [
              Container(
                width: 3.w,
                height: 3.w,
                decoration: BoxDecoration(
                  color: widget.isConnected && widget.isEnabled
                      ? const Color(0xFF00A86B)
                      : widget.isConnected
                          ? const Color(0xFFFFC107)
                          : const Color(0xFFDC3545),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  widget.isConnected && widget.isEnabled
                      ? 'Active - Monitoring for falls'
                      : widget.isConnected
                          ? 'Connected - Tap switch to enable'
                          : 'Sensor not available',
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: widget.isConnected && widget.isEnabled
                        ? const Color(0xFF00A86B)
                        : widget.isConnected
                            ? const Color(0xFFFFC107)
                            : const Color(0xFFDC3545),
                    letterSpacing: 0.25,
                  ),
                ),
              ),
            ],
          ),

          // Manual trigger button
          if (widget.isConnected) ...[
            SizedBox(height: 3.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  widget.onManualTrigger();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFF6B35),
                  side: const BorderSide(
                    color: Color(0xFFFF6B35),
                    width: 2,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'pan_tool',
                      color: const Color(0xFFFF6B35),
                      size: 20.sp,
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      'I Need Help (Manual)',
                      style: GoogleFonts.inter(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
