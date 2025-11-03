import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../services/silvercare_database_service.dart';
import '../../../services/notification_service.dart';

class SOSButtonWidget extends StatefulWidget {
  final VoidCallback? onPressed;
  final bool isEmergencyActive;

  const SOSButtonWidget({
    super.key,
    this.onPressed,
    this.isEmergencyActive = false,
  });

  @override
  State<SOSButtonWidget> createState() => _SOSButtonWidgetState();
}

class _SOSButtonWidgetState extends State<SOSButtonWidget>
    with TickerProviderStateMixin {
  final _databaseService = SilverCareDatabaseService();
  final _notificationService = NotificationService();

  late AnimationController _pulseController;
  late AnimationController _scaleController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;

  bool _isPressed = false;
  bool _isActivating = false;
  int _countdown = 3;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.3,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    if (widget.isEmergencyActive) {
      _startPulseAnimation();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _startPulseAnimation() {
    _pulseController.repeat(reverse: true);
  }

  void _stopPulseAnimation() {
    _pulseController.stop();
    _pulseController.reset();
  }

  Future<void> _triggerSOS() async {
    setState(() {
      _isActivating = true;
      _countdown = 3;
    });

    // Haptic feedback
    HapticFeedback.heavyImpact();

    // Countdown
    for (int i = 3; i > 0; i--) {
      setState(() => _countdown = i);
      await Future.delayed(const Duration(seconds: 1));
      HapticFeedback.mediumImpact();
    }

    try {
      // Create SOS incident in database (triggers push notification via database trigger)
      await _databaseService.createSOSIncident(
        message: 'Emergency assistance requested - SOS activated',
      );

      // Show local notification
      await _notificationService.showSOSAlert(
        id: DateTime.now().millisecondsSinceEpoch,
        message: 'SOS Alert sent to your caregivers',
      );

      // Start pulse animation
      _startPulseAnimation();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🚨 SOS Alert sent! Help is on the way.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ),
        );

        // Call parent callback
        widget.onPressed?.call();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send SOS: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isActivating = false;
          _countdown = 3;
        });
      }
    }
  }

  void _onButtonPressed() {
    if (_isActivating || widget.isEmergencyActive) return;

    setState(() => _isPressed = true);
    _scaleController.forward().then((_) {
      _scaleController.reverse();
      if (mounted) {
        setState(() => _isPressed = false);
      }
    });

    // Show confirmation dialog
    _showSOSConfirmationDialog();
  }

  void _showSOSConfirmationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.warning,
                color: Colors.red[700],
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Emergency Alert',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red[700],
              ),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to send an SOS alert to your caregivers? This will notify them immediately that you need emergency assistance.',
          style: GoogleFonts.inter(
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _triggerSOS();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[600],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Send SOS',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onButtonPressed,
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseAnimation, _scaleAnimation]),
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: widget.isEmergencyActive || _isActivating
                      ? [
                          Colors.red[300]!,
                          Colors.red[500]!,
                          Colors.red[700]!,
                        ]
                      : [
                          Colors.red[400]!,
                          Colors.red[600]!,
                          Colors.red[800]!,
                        ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withAlpha(102),
                    blurRadius: widget.isEmergencyActive
                        ? _pulseAnimation.value * 20
                        : 20,
                    spreadRadius: widget.isEmergencyActive
                        ? _pulseAnimation.value * 10
                        : 5,
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(26),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: _isActivating
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$_countdown',
                              style: GoogleFonts.inter(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.red[700],
                              ),
                            ),
                            Text(
                              'Sending SOS...',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.red[600],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.emergency,
                              size: 48,
                              color: Colors.red[700],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'SOS',
                              style: GoogleFonts.inter(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.red[700],
                              ),
                            ),
                            Text(
                              widget.isEmergencyActive ? 'ACTIVE' : 'EMERGENCY',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.red[600],
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
