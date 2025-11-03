import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Accessibility wizard widget for customizing text size and contrast
/// Helps seniors optimize the app for their visual needs
class AccessibilityWizardWidget extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const AccessibilityWizardWidget({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<AccessibilityWizardWidget> createState() =>
      _AccessibilityWizardWidgetState();
}

class _AccessibilityWizardWidgetState extends State<AccessibilityWizardWidget> {
  double _textSizeMultiplier = 1.0;
  bool _highContrastMode = false;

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
            'Customize Your Experience',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: (24 * _textSizeMultiplier).sp,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          Text(
            'Let\'s adjust the app to work best for you',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              fontSize: (16 * _textSizeMultiplier).sp,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 4.h),

          // Text Size Section
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: _highContrastMode
                  ? Colors.black
                  : AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(3.w),
              border: Border.all(
                color: _highContrastMode
                    ? Colors.white
                    : AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.2),
                width: _highContrastMode ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'text_fields',
                      color: _highContrastMode
                          ? Colors.white
                          : AppTheme.lightTheme.colorScheme.primary,
                      size: 6.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Text Size',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: (18 * _textSizeMultiplier).sp,
                        color: _highContrastMode ? Colors.white : null,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 2.h),

                // Preview Text
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: _highContrastMode
                        ? Colors.grey[900]
                        : AppTheme.lightTheme.colorScheme.surface
                            .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2.w),
                    border: _highContrastMode
                        ? Border.all(color: Colors.white, width: 1)
                        : null,
                  ),
                  child: Text(
                    'This is how your text will look. Make sure it\'s comfortable to read.',
                    style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                      fontSize: (16 * _textSizeMultiplier).sp,
                      color: _highContrastMode ? Colors.white : null,
                      height: 1.5,
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                // Text Size Slider
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Small',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: _highContrastMode ? Colors.white : null,
                          ),
                        ),
                        Text(
                          'Large',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: _highContrastMode ? Colors.white : null,
                          ),
                        ),
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: _highContrastMode
                            ? Colors.white
                            : AppTheme.lightTheme.colorScheme.primary,
                        thumbColor: _highContrastMode
                            ? Colors.white
                            : AppTheme.lightTheme.colorScheme.primary,
                        inactiveTrackColor: _highContrastMode
                            ? Colors.grey[600]
                            : AppTheme.lightTheme.colorScheme.primary
                                .withValues(alpha: 0.3),
                        trackHeight: 4.0,
                        thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 12.0),
                      ),
                      child: Slider(
                        value: _textSizeMultiplier,
                        min: 0.8,
                        max: 2.0,
                        divisions: 12,
                        onChanged: (value) {
                          setState(() {
                            _textSizeMultiplier = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // High Contrast Section
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: _highContrastMode
                  ? Colors.black
                  : AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(3.w),
              border: Border.all(
                color: _highContrastMode
                    ? Colors.white
                    : AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.2),
                width: _highContrastMode ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'contrast',
                      color: _highContrastMode
                          ? Colors.white
                          : AppTheme.lightTheme.colorScheme.primary,
                      size: 6.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'High Contrast Mode',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: (18 * _textSizeMultiplier).sp,
                        color: _highContrastMode ? Colors.white : null,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                Text(
                  'Makes text and buttons easier to see',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: _highContrastMode
                        ? Colors.grey[300]
                        : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    fontSize: (14 * _textSizeMultiplier).sp,
                  ),
                ),

                SizedBox(height: 2.h),

                // High Contrast Toggle
                SwitchListTile(
                  value: _highContrastMode,
                  onChanged: (value) {
                    setState(() {
                      _highContrastMode = value;
                    });
                  },
                  title: Text(
                    'Enable High Contrast',
                    style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                      fontSize: (16 * _textSizeMultiplier).sp,
                      color: _highContrastMode ? Colors.white : null,
                    ),
                  ),
                  activeThumbColor: _highContrastMode
                      ? Colors.white
                      : AppTheme.lightTheme.colorScheme.primary,
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),

          const Spacer(),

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
                        color: _highContrastMode
                            ? Colors.white
                            : AppTheme.lightTheme.colorScheme.primary,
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
                        color: _highContrastMode
                            ? Colors.white
                            : AppTheme.lightTheme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: (16 * _textSizeMultiplier).sp,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 4.w),

              // Next Button
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 7.h,
                  child: ElevatedButton(
                    onPressed: widget.onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _highContrastMode
                          ? Colors.white
                          : AppTheme.lightTheme.colorScheme.primary,
                      foregroundColor:
                          _highContrastMode ? Colors.black : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Continue',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: _highContrastMode ? Colors.black : Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: (16 * _textSizeMultiplier).sp,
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
}
