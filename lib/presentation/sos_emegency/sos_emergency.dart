import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/caregiver_contact_widget.dart';
import './widgets/emergency_button_widget.dart';
import './widgets/fall_detection_widget.dart';
import './widgets/location_sharing_widget.dart';
import './widgets/medical_info_widget.dart';

/// SOS Emergency screen with senior-optimized interface design
class SosEmergency extends StatefulWidget {
  const SosEmergency({super.key});

  @override
  State<SosEmergency> createState() => _SosEmergencyState();
}

class _SosEmergencyState extends State<SosEmergency> {
  bool _isLocationEnabled = true;
  bool _isFallDetectionEnabled = true;
  final bool _isFallDetectionConnected = true;
  bool _isEmergencyActive = false;

  // Mock data for caregivers
  final List<Map<String, dynamic>> _caregivers = [
    {
      'id': 1,
      'name': 'Sarah Johnson',
      'relationship': 'Daughter',
      'phone': '+1 (555) 123-4567',
      'photo':
          'https://images.unsplash.com/photo-1684262855358-88f296a2cfc2',
      'photoDescription':
          'Professional headshot of a woman with shoulder-length brown hair wearing a navy blue blazer, smiling warmly at the camera',
    },
    {
      'id': 2,
      'name': 'Dr. Michael Chen',
      'relationship': 'Primary Care Doctor',
      'phone': '+1 (555) 987-6543',
      'photo':
          'https://images.unsplash.com/photo-1659353887488-b3c443982a57',
      'photoDescription':
          'Professional medical portrait of an Asian male doctor in white coat with stethoscope, standing in a clinical setting',
    },
    {
      'id': 3,
      'name': 'Robert Martinez',
      'relationship': 'Son',
      'phone': '+1 (555) 456-7890',
      'photo':
          'https://images.unsplash.com/photo-1633116180879-9eb29c978e7e',
      'photoDescription':
          'Casual portrait of a Hispanic man with short dark hair wearing a light blue button-down shirt, smiling outdoors',
    },
  ];

  // Mock medical information
  final Map<String, dynamic> _medicalInfo = {
    'medications': [
      'Lisinopril 10mg - Once daily for blood pressure',
      'Metformin 500mg - Twice daily with meals',
      'Atorvastatin 20mg - Once daily at bedtime',
      'Aspirin 81mg - Once daily for heart health',
    ],
    'allergies': [
      'Penicillin - Severe allergic reaction',
      'Shellfish - Anaphylaxis risk',
      'Latex - Contact dermatitis',
    ],
    'conditions': [
      'Type 2 Diabetes - Well controlled',
      'Hypertension - Managed with medication',
      'High Cholesterol - Under treatment',
      'Osteoarthritis - Mild, knees and hands',
    ],
    'emergencyContacts': [
      {
        'name': 'Sarah Johnson',
        'phone': '+1 (555) 123-4567',
        'relationship': 'Daughter',
      },
      {
        'name': 'Robert Martinez',
        'phone': '+1 (555) 456-7890',
        'relationship': 'Son',
      },
    ],
  };

  final String _currentAddress =
      '1234 Maple Street, Springfield, IL 62701, United States';

  @override
  void initState() {
    super.initState();
    // Set status bar to light content for red theme
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    // Reset status bar when leaving
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    super.dispose();
  }

  void _handleEmergencyCall() {
    setState(() {
      _isEmergencyActive = true;
    });

    // Show emergency call dialog
    _showEmergencyCallDialog();
  }

  void _showEmergencyCallDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFDC3545),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'emergency',
              color: Colors.white,
              size: 32.sp,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'EMERGENCY ACTIVE',
                style: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Emergency services have been contacted.',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              'Your location and medical information have been shared.',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.9),
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'location_on',
                    color: Colors.white,
                    size: 20.sp,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      _currentAddress,
                      style: GoogleFonts.inter(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _isEmergencyActive = false;
                });
                HapticFeedback.lightImpact();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFFDC3545),
                padding: EdgeInsets.symmetric(vertical: 2.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'CLOSE',
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleCaregiverCall(Map<String, dynamic> caregiver) {
    HapticFeedback.mediumImpact();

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
              iconName: 'phone',
              color: const Color(0xFF00A86B),
              size: 24.sp,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Calling ${caregiver['name']}',
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'Connecting to ${caregiver['phone']}...',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF6C757D),
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              HapticFeedback.lightImpact();
            },
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6C757D),
              ),
            ),
          ),
        ],
      ),
    );

    // Auto-close dialog after 3 seconds to simulate call connection
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  void _handleLocationToggle(bool enabled) {
    setState(() {
      _isLocationEnabled = enabled;
    });

    if (enabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Location sharing enabled for emergency services',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color(0xFF00A86B),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  void _handleFallDetectionToggle(bool enabled) {
    setState(() {
      _isFallDetectionEnabled = enabled;
    });

    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          enabled
              ? 'Fall detection is now active'
              : 'Fall detection has been disabled',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        backgroundColor:
            enabled ? const Color(0xFF00A86B) : const Color(0xFF6C757D),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleManualFallTrigger() {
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
              iconName: 'pan_tool',
              color: const Color(0xFFFF6B35),
              size: 24.sp,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Manual Help Request',
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'This will notify your caregivers that you need assistance. Emergency services will not be contacted unless you use the main SOS button.',
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF6C757D),
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              HapticFeedback.lightImpact();
            },
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6C757D),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              HapticFeedback.mediumImpact();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Caregivers have been notified that you need assistance',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: const Color(0xFFFF6B35),
                  duration: const Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Send Alert',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDC3545),
      body: SafeArea(
        child: Column(
          children: [
            // Header with close button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CustomIconWidget(
                        iconName: 'close',
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'SOS Emergency',
                      style: GoogleFonts.inter(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(width: 12.w), // Balance the close button
                ],
              ),
            ),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    // Emergency button section
                    SizedBox(
                      height: 40.h,
                      child: EmergencyButtonWidget(
                        onEmergencyCall: _handleEmergencyCall,
                      ),
                    ),

                    // Content cards section
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 2.h),

                          // Location sharing
                          LocationSharingWidget(
                            isLocationEnabled: _isLocationEnabled,
                            onLocationToggle: _handleLocationToggle,
                            currentAddress: _currentAddress,
                          ),

                          // Fall detection
                          FallDetectionWidget(
                            isConnected: _isFallDetectionConnected,
                            isEnabled: _isFallDetectionEnabled,
                            onToggle: _handleFallDetectionToggle,
                            onManualTrigger: _handleManualFallTrigger,
                          ),

                          // Caregiver contacts
                          Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 1.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 1.h),
                                  child: Text(
                                    'Quick Contact Caregivers',
                                    style: GoogleFonts.inter(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1A1A1A),
                                      letterSpacing: 0.15,
                                    ),
                                  ),
                                ),
                                ..._caregivers
                                    .map((caregiver) => CaregiverContactWidget(
                                          caregiver: caregiver,
                                          onCall: () =>
                                              _handleCaregiverCall(caregiver),
                                        )),
                              ],
                            ),
                          ),

                          // Medical information
                          MedicalInfoWidget(
                            medicalInfo: _medicalInfo,
                          ),

                          SizedBox(height: 4.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
