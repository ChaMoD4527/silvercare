import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Medical information summary widget for emergency services
class MedicalInfoWidget extends StatefulWidget {
  final Map<String, dynamic> medicalInfo;

  const MedicalInfoWidget({
    super.key,
    required this.medicalInfo,
  });

  @override
  State<MedicalInfoWidget> createState() => _MedicalInfoWidgetState();
}

class _MedicalInfoWidgetState extends State<MedicalInfoWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Container(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'medical_services',
                    color: const Color(0xFFDC3545),
                    size: 24.sp,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Medical Information',
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A1A),
                        letterSpacing: 0.15,
                      ),
                    ),
                  ),
                  CustomIconWidget(
                    iconName: _isExpanded ? 'expand_less' : 'expand_more',
                    color: const Color(0xFF6C757D),
                    size: 24.sp,
                  ),
                ],
              ),
            ),
          ),

          // Expandable content
          if (_isExpanded) ...[
            Container(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Critical medications
                  _buildMedicalSection(
                    'Current Medications',
                    'medication',
                    widget.medicalInfo['medications'] as List<String>,
                    const Color(0xFF2B5CE6),
                  ),

                  SizedBox(height: 2.h),

                  // Allergies
                  _buildMedicalSection(
                    'Allergies',
                    'warning',
                    widget.medicalInfo['allergies'] as List<String>,
                    const Color(0xFFFF6B35),
                  ),

                  SizedBox(height: 2.h),

                  // Medical conditions
                  _buildMedicalSection(
                    'Medical Conditions',
                    'local_hospital',
                    widget.medicalInfo['conditions'] as List<String>,
                    const Color(0xFF00A86B),
                  ),

                  SizedBox(height: 2.h),

                  // Emergency contacts
                  _buildEmergencyContacts(),
                ],
              ),
            ),
          ] else ...[
            // Collapsed summary
            Container(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 4.w),
              child: Row(
                children: [
                  _buildSummaryChip(
                    '${(widget.medicalInfo['medications'] as List).length} Medications',
                    const Color(0xFF2B5CE6),
                  ),
                  SizedBox(width: 2.w),
                  _buildSummaryChip(
                    '${(widget.medicalInfo['allergies'] as List).length} Allergies',
                    const Color(0xFFFF6B35),
                  ),
                  SizedBox(width: 2.w),
                  _buildSummaryChip(
                    '${(widget.medicalInfo['conditions'] as List).length} Conditions',
                    const Color(0xFF00A86B),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMedicalSection(
    String title,
    String iconName,
    List<String> items,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 20.sp,
            ),
            SizedBox(width: 2.w),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
                letterSpacing: 0.15,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        if (items.isEmpty)
          Text(
            'None reported',
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF6C757D),
              fontStyle: FontStyle.italic,
            ),
          )
        else
          ...items.map((item) => Container(
                margin: EdgeInsets.only(bottom: 0.5.h),
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: color.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 2.w,
                      height: 2.w,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Text(
                        item,
                        style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1A1A1A),
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
      ],
    );
  }

  Widget _buildEmergencyContacts() {
    final contacts =
        widget.medicalInfo['emergencyContacts'] as List<Map<String, dynamic>>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: 'contact_phone',
              color: const Color(0xFFDC3545),
              size: 20.sp,
            ),
            SizedBox(width: 2.w),
            Text(
              'Emergency Contacts',
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
                letterSpacing: 0.15,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        ...contacts.map((contact) => Container(
              margin: EdgeInsets.only(bottom: 1.h),
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE9ECEF),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 12.w,
                    height: 12.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDC3545).withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: CustomIconWidget(
                      iconName: 'person',
                      color: const Color(0xFFDC3545),
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact['name'] as String,
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1A1A1A),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          contact['phone'] as String,
                          style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF6C757D),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildSummaryChip(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}
