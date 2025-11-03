import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/accessibility_wizard_widget.dart';
import './widgets/emergency_setup_widget.dart';
import './widgets/health_permissions_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/voice_tutorial_widget.dart';
import './widgets/welcome_step_widget.dart';

/// Onboarding Flow screen for SilverCare+ app
/// Guides seniors through accessibility-first setup with large UI elements
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  final List<String> _stepTitles = [
    'Welcome to SilverCare+',
    'Customize Your Experience',
    'Learn Voice Commands',
    'Emergency Contacts',
    'Health Permissions',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            ProgressIndicatorWidget(
              currentStep: _currentStep,
              totalSteps: _stepTitles.length,
              stepTitles: _stepTitles,
            ),

            // Onboarding Content
            Expanded(
              child: PageView(
                controller: _pageController,
                physics:
                    const NeverScrollableScrollPhysics(), // Disable swipe gestures
                onPageChanged: (index) {
                  setState(() {
                    _currentStep = index;
                  });
                },
                children: [
                  // Step 1: Welcome
                  WelcomeStepWidget(
                    onNext: () => _nextStep(),
                    onSkip: () => _skipToEnd(),
                  ),

                  // Step 2: Accessibility Wizard
                  AccessibilityWizardWidget(
                    onNext: () => _nextStep(),
                    onBack: () => _previousStep(),
                  ),

                  // Step 3: Voice Tutorial
                  VoiceTutorialWidget(
                    onNext: () => _nextStep(),
                    onBack: () => _previousStep(),
                  ),

                  // Step 4: Emergency Setup
                  EmergencySetupWidget(
                    onNext: () => _nextStep(),
                    onBack: () => _previousStep(),
                  ),

                  // Step 5: Health Permissions
                  HealthPermissionsWidget(
                    onNext: () => _completeOnboarding(),
                    onBack: () => _previousStep(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Navigate to next step
  void _nextStep() {
    if (_currentStep < _stepTitles.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Navigate to previous step
  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Skip to the end of onboarding
  void _skipToEnd() {
    _showSkipConfirmationDialog();
  }

  /// Show confirmation dialog for skipping setup
  void _showSkipConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(3.w),
          ),
          title: Row(
            children: [
              CustomIconWidget(
                iconName: 'info',
                color: AppTheme.lightTheme.colorScheme.tertiary,
                size: 6.w,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  'Skip Setup?',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            'You can always customize these settings later in the app. Are you sure you want to skip the setup?',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Continue Setup',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _completeOnboarding();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2.w),
                ),
              ),
              child: Text(
                'Skip',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Complete onboarding and navigate to home dashboard
  void _completeOnboarding() {
    // Show completion message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: Colors.white,
              size: 5.w,
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Text(
                'Welcome to SilverCare+! Your health companion is ready.',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.w),
        ),
        margin: EdgeInsets.all(4.w),
      ),
    );

    // Navigate to home dashboard after a brief delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-dashboard',
          (route) => false,
        );
      }
    });
  }
}
