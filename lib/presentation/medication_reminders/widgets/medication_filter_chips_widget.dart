import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Filter chips widget for medication types and status filtering
/// Provides accessible filtering options for senior users
class MedicationFilterChipsWidget extends StatelessWidget {
  final List<String> selectedFilters;
  final ValueChanged<List<String>> onFiltersChanged;

  const MedicationFilterChipsWidget({
    super.key,
    required this.selectedFilters,
    required this.onFiltersChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filterOptions = [
      {'label': 'All', 'value': 'all', 'icon': 'medication'},
      {'label': 'Taken', 'value': 'taken', 'icon': 'check_circle'},
      {'label': 'Upcoming', 'value': 'upcoming', 'icon': 'schedule'},
      {'label': 'Overdue', 'value': 'overdue', 'icon': 'warning'},
      {'label': 'Skipped', 'value': 'skipped', 'icon': 'cancel'},
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter Medications',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 1.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filterOptions.map((filter) {
                final isSelected = selectedFilters.contains(filter['value']) ||
                    (filter['value'] == 'all' && selectedFilters.isEmpty);

                return Container(
                  margin: EdgeInsets.only(right: 2.w),
                  child: FilterChip(
                    selected: isSelected,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomIconWidget(
                          iconName: filter['icon'] as String,
                          color: isSelected
                              ? Colors.white
                              : AppTheme.lightTheme.colorScheme.primary,
                          size: 16,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          filter['label'] as String,
                          style: AppTheme.lightTheme.textTheme.labelLarge
                              ?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : AppTheme.lightTheme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    onSelected: (selected) =>
                        _handleFilterSelection(filter['value'] as String),
                    selectedColor: AppTheme.lightTheme.colorScheme.primary,
                    backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                    side: BorderSide(
                      color: isSelected
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.outline,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                    materialTapTargetSize: MaterialTapTargetSize.padded,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// Handle filter selection logic
  void _handleFilterSelection(String filterValue) {
    List<String> newFilters = List.from(selectedFilters);

    if (filterValue == 'all') {
      // Clear all filters when 'All' is selected
      newFilters.clear();
    } else {
      // Toggle individual filter
      if (newFilters.contains(filterValue)) {
        newFilters.remove(filterValue);
      } else {
        newFilters.add(filterValue);
      }
    }

    onFiltersChanged(newFilters);
  }
}
