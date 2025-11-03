import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/appointment_card_widget.dart';
import './widgets/caregiver_contact_widget.dart';
import './widgets/health_summary_card_widget.dart';
import './widgets/medication_card_widget.dart';
import './widgets/sos_floating_button_widget.dart';

/// Home Dashboard screen serving as central hub for seniors
/// Displays medications, appointments, and health summary with accessibility features
class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with TickerProviderStateMixin {
  int _currentBottomNavIndex = 0;
  bool _isRefreshing = false;
  late TabController _tabController;

  // Mock data for medications
  final List<Map<String, dynamic>> _todaysMedications = [
    {
      "id": 1,
      "name": "Lisinopril",
      "dosage": "10mg",
      "type": "Tablet",
      "scheduledTime": "8:00 AM",
      "status": "taken",
      "takenTime": "8:15 AM",
      "instructions": "Take with food",
    },
    {
      "id": 2,
      "name": "Metformin",
      "dosage": "500mg",
      "type": "Tablet",
      "scheduledTime": "12:00 PM",
      "status": "upcoming",
      "instructions": "Take with lunch",
    },
    {
      "id": 3,
      "name": "Atorvastatin",
      "dosage": "20mg",
      "type": "Tablet",
      "scheduledTime": "10:00 AM",
      "status": "missed",
      "instructions": "Take with water",
    },
    {
      "id": 4,
      "name": "Vitamin D3",
      "dosage": "1000 IU",
      "type": "Capsule",
      "scheduledTime": "6:00 PM",
      "status": "upcoming",
      "instructions": "Take with dinner",
    },
  ];

  // Mock data for appointments
  final List<Map<String, dynamic>> _upcomingAppointments = [
    {
      "id": 1,
      "title": "Cardiology Checkup",
      "doctorName": "Sarah Johnson",
      "date": "Today",
      "time": "2:30 PM",
      "location": "Heart Care Center, Suite 205",
      "phone": "+1 (555) 123-4567",
      "isUrgent": false,
    },
    {
      "id": 2,
      "title": "Blood Work",
      "doctorName": "Michael Chen",
      "date": "Tomorrow",
      "time": "9:00 AM",
      "location": "LabCorp - Downtown",
      "phone": "+1 (555) 987-6543",
      "isUrgent": true,
    },
  ];

  // Mock data for health summary
  final Map<String, dynamic> _healthSummary = {
    "lastSync": "2 hours ago",
    "steps": "4,250",
    "stepsChange": "+12% from yesterday",
    "heartRate": "72",
    "heartRateChange": "+2 bpm from average",
    "bloodPressure": "128/82",
    "bpChange": "-5 mmHg from last week",
    "weight": "165",
    "weightChange": "-2 lbs this month",
  };

  // Mock data for caregivers
  final List<Map<String, dynamic>> _caregivers = [
    {
      "id": 1,
      "name": "Sarah",
      "relationship": "Daughter",
      "phone": "+1 (555) 123-4567",
      "avatar":
          "https://images.unsplash.com/photo-1603562380012-2f58e2c8ad21",
      "semanticLabel":
          "Professional headshot of a middle-aged woman with shoulder-length brown hair wearing a blue blouse",
    },
    {
      "id": 2,
      "name": "Dr. Smith",
      "relationship": "Primary Care",
      "phone": "+1 (555) 987-6543",
      "avatar":
          "https://images.unsplash.com/photo-1666887360541-e9a3cec344be",
      "semanticLabel":
          "Professional medical portrait of a doctor with gray hair wearing a white coat and stethoscope",
    },
    {
      "id": 3,
      "name": "Maria",
      "relationship": "Caregiver",
      "phone": "+1 (555) 456-7890",
      "avatar":
          "https://images.unsplash.com/photo-1622567182060-95c7dcf6a2f3",
      "semanticLabel":
          "Friendly portrait of a healthcare worker with dark hair wearing scrubs and a warm smile",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);

    // Simulate data refresh
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isRefreshing = false);

    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Health data updated'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleMedicationAction(Map<String, dynamic> medication, String action) {
    HapticFeedback.mediumImpact();

    setState(() {
      final index =
          _todaysMedications.indexWhere((med) => med['id'] == medication['id']);
      if (index != -1) {
        if (action == 'take') {
          _todaysMedications[index]['status'] = 'taken';
          _todaysMedications[index]['takenTime'] = _getCurrentTime();
        } else if (action == 'skip') {
          _todaysMedications[index]['status'] = 'skipped';
        }
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(action == 'take'
            ? 'Medication marked as taken'
            : 'Medication skipped'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleAppointmentCall(Map<String, dynamic> appointment) {
    HapticFeedback.lightImpact();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call ${appointment['doctorName']}?'),
        content: Text('This will call ${appointment['phone']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // In real app, would initiate phone call
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling ${appointment['doctorName']}...'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text('Call'),
          ),
        ],
      ),
    );
  }

  void _handleCaregiverCall(Map<String, dynamic> caregiver) {
    HapticFeedback.lightImpact();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call ${caregiver['name']}?'),
        content: Text('This will call ${caregiver['phone']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // In real app, would initiate phone call
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling ${caregiver['name']}...'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text('Call'),
          ),
        ],
      ),
    );
  }

  void _handleSOSPressed() {
    HapticFeedback.heavyImpact();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.errorLight,
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'emergency',
              color: Colors.white,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text(
              'Emergency Alert',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        content: Text(
          'This will send an emergency alert to all your caregivers and emergency contacts.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/sos-emergency');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.errorLight,
            ),
            child: Text('Send Alert'),
          ),
        ],
      ),
    );
  }

  void _handleBottomNavTap(int index) {
    setState(() => _currentBottomNavIndex = index);

    switch (index) {
      case 0:
        // Already on home
        break;
      case 1:
        Navigator.pushNamed(context, '/medication-reminders');
        break;
      case 2:
        Navigator.pushNamed(context, '/health-trends');
        break;
      case 3:
        // Connect/Caregivers - could navigate to caregiver management
        break;
    }
  }

  String _getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour > 12
        ? now.hour - 12
        : now.hour == 0
            ? 12
            : now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  String _getCurrentDate() {
    final now = DateTime.now();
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
    final weekdays = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday'
    ];

    return '${weekdays[now.weekday % 7]}, ${months[now.month - 1]} ${now.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundLight,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_getGreeting()}, Margaret',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimaryLight,
                  ),
            ),
            Text(
              _getCurrentDate(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryLight,
                  ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Navigate to settings
            },
            icon: CustomIconWidget(
              iconName: 'settings',
              color: AppTheme.textSecondaryLight,
              size: 24,
            ),
            tooltip: 'Settings',
          ),
          SizedBox(width: 2.w),
        ],
      ),
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _handleRefresh,
            color: AppTheme.primaryLight,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 25.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),

                  // Today's Medications Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'medication',
                          color: AppTheme.primaryLight,
                          size: 24,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'Today\'s Medications',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textPrimaryLight,
                                  ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 1.h),

                  // Medications List
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _todaysMedications.length,
                    itemBuilder: (context, index) {
                      final medication = _todaysMedications[index];
                      return MedicationCardWidget(
                        medication: medication,
                        onTakeNow: () =>
                            _handleMedicationAction(medication, 'take'),
                        onSkip: () =>
                            _handleMedicationAction(medication, 'skip'),
                      );
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Upcoming Appointments Section
                  if (_upcomingAppointments.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'calendar_today',
                            color: AppTheme.primaryLight,
                            size: 24,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            'Upcoming Appointments',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimaryLight,
                                ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 1.h),

                    // Appointments List
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _upcomingAppointments.length,
                      itemBuilder: (context, index) {
                        final appointment = _upcomingAppointments[index];
                        return AppointmentCardWidget(
                          appointment: appointment,
                          onCall: () => _handleAppointmentCall(appointment),
                          onViewDetails: () {
                            // Navigate to appointment details
                          },
                        );
                      },
                    ),

                    SizedBox(height: 3.h),
                  ],

                  // Health Summary Section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'favorite',
                          color: AppTheme.secondaryLight,
                          size: 24,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'Health Overview',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textPrimaryLight,
                                  ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 1.h),

                  HealthSummaryCardWidget(
                    healthData: _healthSummary,
                    onViewTrends: () =>
                        Navigator.pushNamed(context, '/health-trends'),
                  ),

                  SizedBox(height: 3.h),

                  // Quick Contact Section
                  CaregiverContactWidget(
                    caregivers: _caregivers,
                    onCall: _handleCaregiverCall,
                  ),

                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),

          // SOS Floating Button
          SosFloatingButtonWidget(
            onPressed: _handleSOSPressed,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              offset: const Offset(0, -2),
              blurRadius: 8,
              spreadRadius: 0,
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 10.h,
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomNavItem(0, 'home', 'Home'),
                _buildBottomNavItem(1, 'medication', 'Reminders'),
                _buildBottomNavItem(2, 'trending_up', 'Health'),
                _buildBottomNavItem(3, 'people', 'Connect'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(int index, String iconName, String label) {
    final isSelected = _currentBottomNavIndex == index;
    final color =
        isSelected ? AppTheme.primaryLight : AppTheme.textSecondaryLight;

    return Expanded(
      child: InkWell(
        onTap: () => _handleBottomNavTap(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(1.w),
                decoration: isSelected
                    ? BoxDecoration(
                        color: AppTheme.primaryLight.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      )
                    : null,
                child: CustomIconWidget(
                  iconName: iconName,
                  color: color,
                  size: 24,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: color,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
