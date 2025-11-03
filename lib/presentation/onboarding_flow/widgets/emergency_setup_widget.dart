import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Emergency setup widget for adding caregiver contacts
/// Allows seniors to configure emergency contacts for SOS functionality
class EmergencySetupWidget extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;

  const EmergencySetupWidget({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<EmergencySetupWidget> createState() => _EmergencySetupWidgetState();
}

class _EmergencySetupWidgetState extends State<EmergencySetupWidget> {
  final _formKey = GlobalKey<FormState>();
  final _primaryNameController = TextEditingController();
  final _primaryPhoneController = TextEditingController();
  final _secondaryNameController = TextEditingController();
  final _secondaryPhoneController = TextEditingController();

  bool _primaryContactAdded = false;
  bool _secondaryContactAdded = false;

  @override
  void dispose() {
    _primaryNameController.dispose();
    _primaryPhoneController.dispose();
    _secondaryNameController.dispose();
    _secondaryPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Emergency Contacts',
              style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 1.h),

            Text(
              'Add trusted contacts who can help in emergencies',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 4.h),

            // Emergency Info Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.tertiary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(3.w),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.tertiary
                      .withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info',
                    color: AppTheme.lightTheme.colorScheme.tertiary,
                    size: 6.w,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'These contacts will be notified when you use the SOS button',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color:
                            AppTheme.lightTheme.colorScheme.onTertiaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 3.h),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Primary Contact Section
                    _buildContactSection(
                      title: 'Primary Contact',
                      subtitle: 'Your main emergency contact (required)',
                      nameController: _primaryNameController,
                      phoneController: _primaryPhoneController,
                      isAdded: _primaryContactAdded,
                      onAdd: () => _addContact(true),
                      onEdit: () => _editContact(true),
                      icon: 'person',
                      isRequired: true,
                    ),

                    SizedBox(height: 3.h),

                    // Secondary Contact Section
                    _buildContactSection(
                      title: 'Secondary Contact',
                      subtitle: 'Backup emergency contact (optional)',
                      nameController: _secondaryNameController,
                      phoneController: _secondaryPhoneController,
                      isAdded: _secondaryContactAdded,
                      onAdd: () => _addContact(false),
                      onEdit: () => _editContact(false),
                      icon: 'person_add',
                      isRequired: false,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 2.h),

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
                      onPressed: _primaryContactAdded ? widget.onNext : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryContactAdded
                            ? AppTheme.lightTheme.colorScheme.primary
                            : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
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
      ),
    );
  }

  Widget _buildContactSection({
    required String title,
    required String subtitle,
    required TextEditingController nameController,
    required TextEditingController phoneController,
    required bool isAdded,
    required VoidCallback onAdd,
    required VoidCallback onEdit,
    required String icon,
    required bool isRequired,
  }) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              CustomIconWidget(
                iconName: icon,
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 6.w,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isRequired) ...[
                          SizedBox(width: 1.w),
                          Text(
                            '*',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      subtitle,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isAdded)
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.lightTheme.colorScheme.secondary,
                  size: 6.w,
                ),
            ],
          ),

          SizedBox(height: 2.h),

          if (!isAdded) ...[
            // Name Input
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                hintText: 'Enter contact\'s full name',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'person',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 5.w,
                  ),
                ),
              ),
              validator: isRequired
                  ? (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    }
                  : null,
            ),

            SizedBox(height: 2.h),

            // Phone Input
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                hintText: 'Enter phone number',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'phone',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 5.w,
                  ),
                ),
              ),
              validator: isRequired
                  ? (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a phone number';
                      }
                      if (value.trim().length < 10) {
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    }
                  : null,
            ),

            SizedBox(height: 2.h),

            // Add Contact Button
            SizedBox(
              width: double.infinity,
              height: 6.h,
              child: ElevatedButton(
                onPressed: onAdd,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                ),
                child: Text(
                  'Add Contact',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ] else ...[
            // Contact Display
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.secondary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(2.w),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.secondary
                      .withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nameController.text,
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    phoneController.text,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 1.h),

            // Edit Button
            TextButton(
              onPressed: onEdit,
              child: Text(
                'Edit Contact',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _addContact(bool isPrimary) {
    final nameController =
        isPrimary ? _primaryNameController : _secondaryNameController;
    final phoneController =
        isPrimary ? _primaryPhoneController : _secondaryPhoneController;

    if (isPrimary) {
      if (_formKey.currentState?.validate() ?? false) {
        setState(() {
          _primaryContactAdded = true;
        });
      }
    } else {
      if (nameController.text.trim().isNotEmpty &&
          phoneController.text.trim().isNotEmpty) {
        setState(() {
          _secondaryContactAdded = true;
        });
      }
    }
  }

  void _editContact(bool isPrimary) {
    setState(() {
      if (isPrimary) {
        _primaryContactAdded = false;
      } else {
        _secondaryContactAdded = false;
      }
    });
  }
}
