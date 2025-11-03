import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Widget for displaying health metrics summary with trend indicators
class HealthSummaryCardWidget extends StatelessWidget {
  final Map<String, dynamic> healthData;
  final VoidCallback? onViewTrends;

  const HealthSummaryCardWidget({
    super.key,
    required this.healthData,
    this.onViewTrends,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: 90.w,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 2.0,
        shadowColor: AppTheme.shadowLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
          side: BorderSide(
              color: AppTheme.secondaryLight.withValues(alpha: 0.2),
              width: 1.0),
        ),
        child: Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with sync status
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: AppTheme.secondaryLight.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: CustomIconWidget(
                      iconName: 'favorite',
                      color: AppTheme.secondaryLight,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Health Summary',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimaryLight,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'sync',
                              color: AppTheme.textSecondaryLight,
                              size: 12,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              'Last synced: ${healthData['lastSync']}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: onViewTrends,
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.primaryLight,
                      padding:
                          EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
                    ),
                    child: Text(
                      'View All',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppTheme.primaryLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              // Health metrics grid
              Row(
                children: [
                  Expanded(
                    child: _buildMetricItem(
                      context,
                      'Steps',
                      '${healthData['steps']}',
                      'steps',
                      healthData['stepsChange'] as String,
                      _getTrendColor(healthData['stepsChange'] as String),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: _buildMetricItem(
                      context,
                      'Heart Rate',
                      '${healthData['heartRate']} bpm',
                      'favorite',
                      healthData['heartRateChange'] as String,
                      _getTrendColor(healthData['heartRateChange'] as String),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              Row(
                children: [
                  Expanded(
                    child: _buildMetricItem(
                      context,
                      'Blood Pressure',
                      healthData['bloodPressure'] as String,
                      'monitor_heart',
                      healthData['bpChange'] as String,
                      _getTrendColor(healthData['bpChange'] as String),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: _buildMetricItem(
                      context,
                      'Weight',
                      '${healthData['weight']} lbs',
                      'scale',
                      healthData['weightChange'] as String,
                      _getTrendColor(healthData['weightChange'] as String),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              // Action button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onViewTrends,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.secondaryLight,
                    side: BorderSide(color: AppTheme.secondaryLight),
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'trending_up',
                        color: AppTheme.secondaryLight,
                        size: 18,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'View Health Trends',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.secondaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricItem(
    BuildContext context,
    String label,
    String value,
    String iconName,
    String change,
    Color changeColor,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.backgroundLight,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: AppTheme.dividerLight.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: iconName,
                color: AppTheme.textSecondaryLight,
                size: 16,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimaryLight,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 0.5.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: change.startsWith('+')
                    ? 'trending_up'
                    : change.startsWith('-')
                        ? 'trending_down'
                        : 'trending_flat',
                color: changeColor,
                size: 12,
              ),
              SizedBox(width: 1.w),
              Expanded(
                child: Text(
                  change,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: changeColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getTrendColor(String change) {
    if (change.startsWith('+')) {
      return AppTheme.successLight;
    } else if (change.startsWith('-')) {
      return AppTheme.errorLight;
    } else {
      return AppTheme.textSecondaryLight;
    }
  }
}
