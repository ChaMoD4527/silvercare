import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// GPS location sharing widget with privacy controls
class LocationSharingWidget extends StatefulWidget {
  final bool isLocationEnabled;
  final ValueChanged<bool> onLocationToggle;
  final String currentAddress;

  const LocationSharingWidget({
    super.key,
    required this.isLocationEnabled,
    required this.onLocationToggle,
    required this.currentAddress,
  });

  @override
  State<LocationSharingWidget> createState() => _LocationSharingWidgetState();
}

class _LocationSharingWidgetState extends State<LocationSharingWidget> {
  bool _showPrivacyInfo = false;

  void _toggleLocationSharing(bool value) {
    HapticFeedback.lightImpact();

    if (value && !widget.isLocationEnabled) {
      // Show privacy explanation before enabling
      _showLocationPermissionDialog();
    } else {
      widget.onLocationToggle(value);
    }
  }

  void _showLocationPermissionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'location_on',
              color: const Color(0xFF2B5CE6),
              size: 24.sp,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Location Sharing',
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
              'Your location will be shared with emergency services and caregivers when you activate SOS.',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6C757D),
                height: 1.5,
              ),
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: const Color(0xFF2B5CE6).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'security',
                    color: const Color(0xFF2B5CE6),
                    size: 20.sp,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Your privacy is protected. Location is only shared during emergencies.',
                      style: GoogleFonts.inter(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF2B5CE6),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
              widget.onLocationToggle(true);
              HapticFeedback.mediumImpact();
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
              'Enable',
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
          // Header with toggle
          Row(
            children: [
              CustomIconWidget(
                iconName: 'location_on',
                color: widget.isLocationEnabled
                    ? const Color(0xFF00A86B)
                    : const Color(0xFF6C757D),
                size: 24.sp,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Location Sharing',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                    letterSpacing: 0.15,
                  ),
                ),
              ),
              Switch(
                value: widget.isLocationEnabled,
                onChanged: _toggleLocationSharing,
                activeThumbColor: const Color(0xFF00A86B),
                inactiveThumbColor: const Color(0xFF6C757D),
                inactiveTrackColor:
                    const Color(0xFF6C757D).withValues(alpha: 0.3),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Status and address
          if (widget.isLocationEnabled) ...[
            Row(
              children: [
                Container(
                  width: 3.w,
                  height: 3.w,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00A86B),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  'Location sharing enabled',
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF00A86B),
                    letterSpacing: 0.25,
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE9ECEF),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'home',
                    color: const Color(0xFF6C757D),
                    size: 18.sp,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      widget.currentAddress,
                      style: GoogleFonts.inter(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF6C757D),
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Row(
              children: [
                Container(
                  width: 3.w,
                  height: 3.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C757D),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  'Location sharing disabled',
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6C757D),
                    letterSpacing: 0.25,
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.h),
            Text(
              'Enable location sharing to help emergency services find you quickly.',
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6C757D),
                height: 1.4,
              ),
            ),
          ],

          // Privacy info toggle
          SizedBox(height: 2.h),

          GestureDetector(
            onTap: () {
              setState(() {
                _showPrivacyInfo = !_showPrivacyInfo;
              });
              HapticFeedback.lightImpact();
            },
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: _showPrivacyInfo ? 'expand_less' : 'expand_more',
                  color: const Color(0xFF2B5CE6),
                  size: 20.sp,
                ),
                SizedBox(width: 2.w),
                Text(
                  'Privacy Information',
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF2B5CE6),
                    letterSpacing: 0.25,
                  ),
                ),
              ],
            ),
          ),

          if (_showPrivacyInfo) ...[
            SizedBox(height: 1.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: const Color(0xFF2B5CE6).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Your location is only shared when you activate the SOS emergency button. Location data is encrypted and only accessible to emergency services and your designated caregivers.',
                style: GoogleFonts.inter(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF6C757D),
                  height: 1.4,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
