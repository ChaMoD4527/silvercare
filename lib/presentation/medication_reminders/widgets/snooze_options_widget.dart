import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Snooze options widget for medication reminders
/// Provides quick snooze duration selection
class SnoozeOptionsWidget extends StatelessWidget {
  final ValueChanged<int>? onSnoozeSelected;

  const SnoozeOptionsWidget({
    super.key,
    this.onSnoozeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final snoozeOptions = [
      {'duration': 5, 'label': '5 Minutes', 'icon': 'timer'},
      {'duration': 10, 'label': '10 Minutes', 'icon': 'timer_10'},
      {'duration': 30, 'label': '30 Minutes', 'icon': 'timer_30'},
    ];

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 12.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: 3.h),

          // Title
          Text(
            'Snooze Reminder',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 1.h),

          Text(
            'How long would you like to snooze this reminder?',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontSize: 14.sp,
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),

          // Snooze options
          ...snoozeOptions.map((option) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 2.h),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  onSnoozeSelected?.call(option['duration'] as int);
                },
                icon: CustomIconWidget(
                  iconName: option['icon'] as String,
                  color: Colors.white,
                  size: 24,
                ),
                label: Text(
                  option['label'] as String,
                  style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                  padding: EdgeInsets.symmetric(vertical: 2.5.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          }),

          // Cancel button
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
}
