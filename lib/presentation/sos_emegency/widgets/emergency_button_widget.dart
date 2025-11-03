import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Large emergency button widget with countdown confirmation
class EmergencyButtonWidget extends StatefulWidget {
  final VoidCallback onEmergencyCall;

  const EmergencyButtonWidget({
    super.key,
    required this.onEmergencyCall,
  });

  @override
  State<EmergencyButtonWidget> createState() => _EmergencyButtonWidgetState();
}

class _EmergencyButtonWidgetState extends State<EmergencyButtonWidget>
    with TickerProviderStateMixin {
  bool _isConfirming = false;
  int _countdown = 3;
  late AnimationController _pulseController;
  late AnimationController _countdownController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _countdownController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _countdownController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _countdownController.dispose();
    super.dispose();
  }

  void _startEmergencyCountdown() {
    if (_isConfirming) return;

    setState(() {
      _isConfirming = true;
      _countdown = 3;
    });

    // Haptic feedback for emergency action
    HapticFeedback.heavyImpact();

    _countdownController.forward();

    // Start countdown timer
    _startCountdownTimer();
  }

  void _startCountdownTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted || !_isConfirming) return;

      setState(() {
        _countdown--;
      });

      if (_countdown > 0) {
        HapticFeedback.selectionClick();
        _startCountdownTimer();
      } else {
        // Emergency call confirmed
        HapticFeedback.heavyImpact();
        widget.onEmergencyCall();
        _resetConfirmation();
      }
    });
  }

  void _cancelEmergency() {
    setState(() {
      _isConfirming = false;
      _countdown = 3;
    });

    _countdownController.reset();
    HapticFeedback.lightImpact();
  }

  void _resetConfirmation() {
    setState(() {
      _isConfirming = false;
      _countdown = 3;
    });

    _countdownController.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Emergency instruction text
        if (!_isConfirming) ...[
          Text(
            'Press and hold for emergency',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.9),
              letterSpacing: 0.15,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
        ],

        // Countdown text during confirmation
        if (_isConfirming) ...[
          Text(
            'Calling emergency services in',
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.9),
              letterSpacing: 0.15,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Text(
            '$_countdown',
            style: GoogleFonts.inter(
              fontSize: 48.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
        ],

        // Main emergency button
        AnimatedBuilder(
          animation: _isConfirming ? _scaleAnimation : _pulseAnimation,
          builder: (context, child) {
            final scale =
                _isConfirming ? _scaleAnimation.value : _pulseAnimation.value;

            return Transform.scale(
              scale: scale,
              child: GestureDetector(
                onLongPress: _isConfirming ? null : _startEmergencyCountdown,
                onTap: _isConfirming
                    ? null
                    : () {
                        HapticFeedback.lightImpact();
                        // Show instruction for long press
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Hold button for 2 seconds to activate emergency call',
                              style: GoogleFonts.inter(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            backgroundColor: const Color(0xFFDC3545),
                            duration: const Duration(seconds: 2),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                child: Container(
                  width: 60.w,
                  height: 60.w,
                  decoration: BoxDecoration(
                    color: _isConfirming
                        ? const Color(0xFFDC3545).withValues(alpha: 0.9)
                        : const Color(0xFFDC3545),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFDC3545).withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'phone',
                        color: Colors.white,
                        size: 32.sp,
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'CALL 911',
                        style: GoogleFonts.inter(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.0,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Cancel button during confirmation
        if (_isConfirming) ...[
          SizedBox(height: 4.h),
          ElevatedButton(
            onPressed: _cancelEmergency,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Colors.white, width: 2),
              ),
            ),
            child: Text(
              'CANCEL',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
