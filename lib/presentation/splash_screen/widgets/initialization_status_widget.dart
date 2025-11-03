import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Initialization status widget showing system readiness
/// Provides clear feedback on app initialization progress for seniors
class InitializationStatusWidget extends StatelessWidget {
  /// List of initialization steps with their status
  final List<InitializationStep> steps;

  /// Whether to show detailed status
  final bool showDetails;

  const InitializationStatusWidget({
    super.key,
    required this.steps,
    this.showDetails = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (!showDetails) {
      return const SizedBox.shrink();
    }

    return Container(
      width: 85.w,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'System Status',
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
              letterSpacing: 0.2,
            ),
          ),

          SizedBox(height: 2.h),

          // Status items
          ...steps.map((step) => _buildStatusItem(context, step)),
        ],
      ),
    );
  }

  /// Build individual status item
  Widget _buildStatusItem(BuildContext context, InitializationStep step) {
    final theme = Theme.of(context);

    Color statusColor;
    IconData statusIcon;

    switch (step.status) {
      case InitializationStatus.pending:
        statusColor = theme.colorScheme.onSurface.withValues(alpha: 0.4);
        statusIcon = Icons.schedule;
        break;
      case InitializationStatus.inProgress:
        statusColor = AppTheme.lightTheme.primaryColor;
        statusIcon = Icons.refresh;
        break;
      case InitializationStatus.completed:
        statusColor = AppTheme.lightTheme.colorScheme.secondary;
        statusIcon = Icons.check_circle;
        break;
      case InitializationStatus.failed:
        statusColor = AppTheme.lightTheme.colorScheme.error;
        statusIcon = Icons.error;
        break;
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 1.5.h),
      child: Row(
        children: [
          // Status icon
          CustomIconWidget(
            iconName: _getIconName(statusIcon),
            color: statusColor,
            size: 5.w,
          ),

          SizedBox(width: 3.w),

          // Step description
          Expanded(
            child: Text(
              step.description,
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSurface,
                letterSpacing: 0.1,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // Loading indicator for in-progress items
          if (step.status == InitializationStatus.inProgress)
            SizedBox(
              width: 4.w,
              height: 4.w,
              child: CircularProgressIndicator(
                strokeWidth: 0.5.w,
                valueColor: AlwaysStoppedAnimation<Color>(statusColor),
              ),
            ),
        ],
      ),
    );
  }

  /// Convert IconData to string name for CustomIconWidget
  String _getIconName(IconData iconData) {
    if (iconData == Icons.schedule) return 'schedule';
    if (iconData == Icons.refresh) return 'refresh';
    if (iconData == Icons.check_circle) return 'check_circle';
    if (iconData == Icons.error) return 'error';
    return 'help';
  }
}

/// Initialization step data class
class InitializationStep {
  final String description;
  final InitializationStatus status;
  final String? errorMessage;

  const InitializationStep({
    required this.description,
    required this.status,
    this.errorMessage,
  });
}

/// Initialization status enum
enum InitializationStatus {
  pending,
  inProgress,
  completed,
  failed,
}
