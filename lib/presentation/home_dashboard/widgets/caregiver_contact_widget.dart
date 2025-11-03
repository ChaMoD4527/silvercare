import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Widget for displaying caregiver contacts with quick call functionality
class CaregiverContactWidget extends StatelessWidget {
  final List<Map<String, dynamic>> caregivers;
  final Function(Map<String, dynamic>)? onCall;

  const CaregiverContactWidget({
    super.key,
    required this.caregivers,
    this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 2.0,
        shadowColor: AppTheme.shadowLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'people',
                    color: AppTheme.primaryLight,
                    size: 24,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Quick Contact',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimaryLight,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              // Caregiver list
              SizedBox(
                height: 12.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: caregivers.length,
                  separatorBuilder: (context, index) => SizedBox(width: 3.w),
                  itemBuilder: (context, index) {
                    final caregiver = caregivers[index];
                    return _buildCaregiverItem(context, caregiver);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCaregiverItem(
      BuildContext context, Map<String, dynamic> caregiver) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => onCall?.call(caregiver),
      child: Container(
        width: 20.w,
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: AppTheme.backgroundLight,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: AppTheme.dividerLight),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Avatar
            Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.primaryLight, width: 2.0),
              ),
              child: ClipOval(
                child: CustomImageWidget(
                  imageUrl: caregiver['avatar'] as String,
                  width: 12.w,
                  height: 12.w,
                  fit: BoxFit.cover,
                  semanticLabel: caregiver['semanticLabel'] as String,
                ),
              ),
            ),

            SizedBox(height: 1.h),

            // Name
            Text(
              caregiver['name'] as String,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryLight,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 0.5.h),

            // Relationship
            Text(
              caregiver['relationship'] as String,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppTheme.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 1.h),

            // Call button
            Container(
              padding: EdgeInsets.all(1.w),
              decoration: BoxDecoration(
                color: AppTheme.primaryLight,
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'phone',
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
