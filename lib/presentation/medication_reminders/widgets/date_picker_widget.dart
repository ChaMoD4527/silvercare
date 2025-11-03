import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Date picker widget for viewing medications on different days
/// Optimized for senior users with large touch targets
class DatePickerWidget extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateChanged;

  const DatePickerWidget({
    super.key,
    required this.selectedDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Viewing medications for',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontSize: 14.sp,
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  _formatSelectedDate(),
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _buildDateNavigationButton(
                icon: 'chevron_left',
                onPressed: () => _navigateDate(-1),
                tooltip: 'Previous day',
              ),
              SizedBox(width: 2.w),
              _buildDatePickerButton(context),
              SizedBox(width: 2.w),
              _buildDateNavigationButton(
                icon: 'chevron_right',
                onPressed: () => _navigateDate(1),
                tooltip: 'Next day',
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build date navigation button (previous/next)
  Widget _buildDateNavigationButton({
    required String icon,
    required VoidCallback onPressed,
    required String tooltip,
  }) {
    return SizedBox(
      width: 12.w,
      height: 6.h,
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: CustomIconWidget(
          iconName: icon,
          color: AppTheme.lightTheme.colorScheme.primary,
          size: 24,
        ),
        style: IconButton.styleFrom(
          backgroundColor:
              AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Build main date picker button
  Widget _buildDatePickerButton(BuildContext context) {
    return SizedBox(
      height: 6.h,
      child: ElevatedButton.icon(
        onPressed: () => _showDatePicker(context),
        icon: CustomIconWidget(
          iconName: 'calendar_today',
          color: Colors.white,
          size: 20,
        ),
        label: Text(
          'Change Date',
          style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.lightTheme.colorScheme.primary,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Navigate to previous or next day
  void _navigateDate(int days) {
    final newDate = selectedDate.add(Duration(days: days));
    onDateChanged(newDate);
  }

  /// Show date picker dialog
  Future<void> _showDatePicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: AppTheme.lightTheme.colorScheme,
            textTheme: AppTheme.lightTheme.textTheme,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      onDateChanged(picked);
    }
  }

  /// Format selected date for display
  String _formatSelectedDate() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

    if (selected == today) {
      return 'Today, ${_formatDate(selectedDate)}';
    } else if (selected == today.add(const Duration(days: 1))) {
      return 'Tomorrow, ${_formatDate(selectedDate)}';
    } else if (selected == today.subtract(const Duration(days: 1))) {
      return 'Yesterday, ${_formatDate(selectedDate)}';
    } else {
      return _formatDate(selectedDate);
    }
  }

  /// Format date string
  String _formatDate(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
