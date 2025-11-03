import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Voice commands tutorial widget with practice prompts
/// Teaches seniors how to use voice controls effectively
class VoiceTutorialWidget extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const VoiceTutorialWidget({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<VoiceTutorialWidget> createState() => _VoiceTutorialWidgetState();
}

class _VoiceTutorialWidgetState extends State<VoiceTutorialWidget> {
  bool _isListening = false;
  int _currentCommandIndex = 0;
  bool _commandCompleted = false;

  final List<Map<String, dynamic>> _voiceCommands = [
    {
      'command': 'Show my reminders',
      'description': 'View your medication reminders',
      'icon': 'medication',
      'example': 'Try saying: "Show my reminders"',
    },
    {
      'command': 'Mark medication taken',
      'description': 'Confirm you\'ve taken your medicine',
      'icon': 'check_circle',
      'example': 'Try saying: "Mark medication taken"',
    },
    {
      'command': 'Call for help',
      'description': 'Emergency assistance',
      'icon': 'emergency',
      'example': 'Try saying: "Call for help"',
    },
    {
      'command': 'Check my health',
      'description': 'View your health trends',
      'icon': 'trending_up',
      'example': 'Try saying: "Check my health"',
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
            'Voice Commands',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 1.h),

          Text(
            'Use your voice to control the app hands-free',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 4.h),

          // Voice Commands List
          Expanded(
            child: ListView.builder(
              itemCount: _voiceCommands.length,
              itemBuilder: (context, index) {
                final command = _voiceCommands[index];
                final isActive = index == _currentCommandIndex;

                return Container(
                  margin: EdgeInsets.only(bottom: 2.h),
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppTheme.lightTheme.colorScheme.primary
                            .withValues(alpha: 0.1)
                        : AppTheme.lightTheme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(3.w),
                    border: Border.all(
                      color: isActive
                          ? AppTheme.lightTheme.colorScheme.primary
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.2),
                      width: isActive ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Icon
                      Container(
                        width: 12.w,
                        height: 12.w,
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppTheme.lightTheme.colorScheme.primary
                              : AppTheme.lightTheme.colorScheme.primary
                                  .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        child: CustomIconWidget(
                          iconName: command['icon'],
                          color: isActive
                              ? Colors.white
                              : AppTheme.lightTheme.colorScheme.primary,
                          size: 6.w,
                        ),
                      ),

                      SizedBox(width: 3.w),

                      // Command Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '"${command['command']}"',
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isActive
                                    ? AppTheme.lightTheme.colorScheme.primary
                                    : null,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              command['description'],
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (isActive) ...[
                              SizedBox(height: 1.h),
                              Text(
                                command['example'],
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color:
                                      AppTheme.lightTheme.colorScheme.primary,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Status Indicator
                      if (index < _currentCommandIndex)
                        CustomIconWidget(
                          iconName: 'check_circle',
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          size: 6.w,
                        )
                      else if (isActive && _commandCompleted)
                        CustomIconWidget(
                          iconName: 'check_circle',
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          size: 6.w,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 2.h),

          // Practice Section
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
            child: Column(
              children: [
                Text(
                  'Practice Voice Command',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 2.h),

                // Microphone Button
                GestureDetector(
                  onTap: _toggleListening,
                  child: Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      color: _isListening
                          ? AppTheme.lightTheme.colorScheme.secondary
                          : AppTheme.lightTheme.colorScheme.primary,
                      shape: BoxShape.circle,
                      boxShadow: _isListening
                          ? [
                              BoxShadow(
                                color: AppTheme.lightTheme.colorScheme.secondary
                                    .withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ]
                          : null,
                    ),
                    child: CustomIconWidget(
                      iconName: _isListening ? 'mic' : 'mic_none',
                      color: Colors.white,
                      size: 8.w,
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                Text(
                  _isListening
                      ? 'Listening... Say the command above'
                      : 'Tap the microphone to practice',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),

                if (_commandCompleted) ...[
                  SizedBox(height: 1.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'check_circle',
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        size: 5.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Great! Command recognized',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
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

              // Next Button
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
                      'Continue',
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

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
    });

    if (_isListening) {
      // Simulate voice recognition after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted && _isListening) {
          setState(() {
            _isListening = false;
            _commandCompleted = true;
          });

          // Move to next command after 2 seconds
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted && _currentCommandIndex < _voiceCommands.length - 1) {
              setState(() {
                _currentCommandIndex++;
                _commandCompleted = false;
              });
            }
          });
        }
      });
    }
  }
}