import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Health permissions widget for connecting health data sources
/// Explains benefits and requests permissions for health integrations
class HealthPermissionsWidget extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const HealthPermissionsWidget({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<HealthPermissionsWidget> createState() =>
      _HealthPermissionsWidgetState();
}

class _HealthPermissionsWidgetState extends State<HealthPermissionsWidget> {
  bool _healthKitEnabled = false;
  bool _googleFitEnabled = false;
  bool _locationEnabled = false;
  bool _notificationsEnabled = false;

  final List<Map<String, dynamic>> _permissions = [
    {
      'title': 'Health Data',
      'description':
          'Connect to Apple Health or Google Fit to track your wellness',
      'icon': 'favorite',
      'benefits': [
        'Automatic step counting',
        'Heart rate monitoring',
        'Sleep pattern tracking',
        'Health trend analysis',
      ],
      'enabled': false,
      'key': 'health',
    },
    {
      'title': 'Location Services',
      'description': 'Share your location during emergencies for faster help',
      'icon': 'location_on',
      'benefits': [
        'Emergency location sharing',
        'Find nearby pharmacies',
        'Weather-based health alerts',
        'Activity location tracking',
      ],
      'enabled': false,
      'key': 'location',
    },
    {
      'title': 'Notifications',
      'description': 'Receive medication reminders and health alerts',
      'icon': 'notifications',
      'benefits': [
        'Medication reminders',
        'Appointment alerts',
        'Health goal notifications',
        'Emergency contact alerts',
      ],
      'enabled': false,
      'key': 'notifications',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Health Permissions',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          Text(
            'Enable these features to get the most from SilverCare+',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 4.h),

          // Permissions List
          Expanded(
            child: ListView.builder(
              itemCount: _permissions.length,
              itemBuilder: (context, index) {
                final permission = _permissions[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 3.h),
                  child: _buildPermissionCard(permission, index),
                );
              },
            ),
          ),

          SizedBox(height: 2.h),

          // Privacy Notice
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(3.w),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'security',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Privacy is Protected',
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        'Your health data stays on your device and is never shared without your permission.',
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // Navigation Buttons
          Row(
            children: [
              // Back Button
              Expanded(
                child: SizedBox(
                  height: 7.h,
                  child: OutlinedButton(
                    onPressed: widget.onBack,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: AppTheme.lightTheme.colorScheme.primary,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                    ),
                    child: Text(
                      'Back',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 4.w),

              // Complete Setup Button
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 7.h,
                  child: ElevatedButton(
                    onPressed: widget.onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Complete Setup',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionCard(Map<String, dynamic> permission, int index) {
    final isEnabled = _getPermissionStatus(permission['key']);

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: isEnabled
              ? AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.3)
              : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          width: isEnabled ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Permission Header
          Row(
            children: [
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: isEnabled
                      ? AppTheme.lightTheme.colorScheme.primary
                      : AppTheme.lightTheme.colorScheme.primary
                          .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(2.w),
                ),
                child: CustomIconWidget(
                  iconName: permission['icon'],
                  color: isEnabled
                      ? Colors.white
                      : AppTheme.lightTheme.colorScheme.primary,
                  size: 6.w,
                ),
              ),

              SizedBox(width: 3.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      permission['title'],
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      permission['description'],
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              // Toggle Switch
              Switch(
                value: isEnabled,
                onChanged: (value) =>
                    _togglePermission(permission['key'], value),
                activeThumbColor: AppTheme.lightTheme.colorScheme.primary,
              ),
            ],
          ),

          if (isEnabled) ...[
            SizedBox(height: 2.h),

            // Benefits List
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(2.w),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Benefits:',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.primary,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ...(permission['benefits'] as List<String>).map((benefit) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 0.5.h),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'check',
                            color: AppTheme.lightTheme.colorScheme.secondary,
                            size: 4.w,
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: Text(
                              benefit,
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  bool _getPermissionStatus(String key) {
    switch (key) {
      case 'health':
        return _healthKitEnabled || _googleFitEnabled;
      case 'location':
        return _locationEnabled;
      case 'notifications':
        return _notificationsEnabled;
      default:
        return false;
    }
  }

  void _togglePermission(String key, bool value) {
    setState(() {
      switch (key) {
        case 'health':
          _healthKitEnabled = value;
          _googleFitEnabled = value;
          break;
        case 'location':
          _locationEnabled = value;
          break;
        case 'notifications':
          _notificationsEnabled = value;
          break;
      }
    });

    // Simulate permission request
    if (value) {
      _requestPermission(key);
    }
  }

  void _requestPermission(String key) {
    // Simulate permission request process
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${key.toUpperCase()} permission granted'),
            backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });
  }
}
