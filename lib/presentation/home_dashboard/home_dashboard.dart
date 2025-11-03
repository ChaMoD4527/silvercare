import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/appointment_card_widget.dart';
import './widgets/caregiver_contact_widget.dart';
import './widgets/health_summary_card_widget.dart';
import './widgets/medication_card_widget.dart';
import './widgets/sos_floating_button_widget.dart';

// --- MAIN WIDGET WITH SCAFFOLD AND NAVIGATION ---

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late final TabController _remindersTabController;

  @override
  void initState() {
    super.initState();
    _remindersTabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _remindersTabController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  PreferredSizeWidget? _buildAppBar() {
    switch (_selectedIndex) {
      case 0: // Home
        return AppBar(
          backgroundColor: AppTheme.backgroundLight,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${_getGreeting()}, Margaret', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),
              Text(_getCurrentDate(), style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondaryLight,),),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: CustomIconWidget(iconName: 'settings', color: AppTheme.textSecondaryLight, size: 24,), tooltip: 'Settings',),
            SizedBox(width: 2.w),
          ],
        );
      case 1: // Reminders
        return AppBar(
          backgroundColor: AppTheme.backgroundLight,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text('My Reminders', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),
          bottom: TabBar(
            controller: _remindersTabController,
            labelColor: AppTheme.primaryLight,
            unselectedLabelColor: AppTheme.textSecondaryLight,
            indicatorColor: AppTheme.primaryLight,
            tabs: const [Tab(text: 'Medications'), Tab(text: 'Appointments')],
          ),
        );
      case 2: // Health
        return AppBar(
          backgroundColor: AppTheme.backgroundLight,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text('Health Trends', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),
        );
      case 3: // Connect
        return AppBar(
          backgroundColor: AppTheme.backgroundLight,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text('Caregivers & Family', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),
        );
      default:
        return null;
    }
  }

  Widget? _buildFloatingActionButton() {
    switch (_selectedIndex) {
      case 1: // Reminders
        return FloatingActionButton(onPressed: () {}, backgroundColor: AppTheme.primaryLight, child: const Icon(Icons.add, color: Colors.white),);
      case 3: // Connect
        return FloatingActionButton.extended(onPressed: () {}, backgroundColor: AppTheme.primaryLight, icon: const Icon(Icons.add, color: Colors.white), label: const Text("Add Contact", style: TextStyle(color: Colors.white)),);
      default:
        return null;
    }
  }
  
  String _getGreeting() {final h=DateTime.now().hour;return h<12?'Good Morning':h<17?'Good Afternoon':'Good Evening';}
  String _getCurrentDate() {final n=DateTime.now();final m=['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];final w=['Sun','Mon','Tue','Wed','Thu','Fri','Sat'];return'${w[n.weekday%7]}, ${m[n.month-1]} ${n.day}';}

  @override
  Widget build(BuildContext context) {
    // We pass the TabController down to the RemindersScreenContent widget
    final pages = [
      const HomeScreenContent(),
      RemindersScreenContent(tabController: _remindersTabController),
      const HealthScreenContent(),
      const ConnectScreenContent(),
    ];

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: _buildAppBar(),
      body: pages.elementAt(_selectedIndex),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          boxShadow: [
            BoxShadow(color: AppTheme.shadowLight, offset: const Offset(0, -2), blurRadius: 8, spreadRadius: 0,),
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
    final isSelected = _selectedIndex == index;
    final color = isSelected ? AppTheme.primaryLight : AppTheme.textSecondaryLight;
    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(1.w),
                decoration: isSelected ? BoxDecoration(color: AppTheme.primaryLight.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8),) : null,
                child: CustomIconWidget(iconName: iconName, color: color, size: 24,),
              ),
              SizedBox(height: 0.5.h),
              Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,),
            ],
          ),
        ),
      ),
    );
  }
}

// --- TAB 1: HOME SCREEN CONTENT ---
class HomeScreenContent extends StatefulWidget {
  const HomeScreenContent({super.key});
  @override
  State<HomeScreenContent> createState() => _HomeScreenContentState();
}
class _HomeScreenContentState extends State<HomeScreenContent> {
  final List<Map<String, dynamic>> _todaysMedications = [{"id":1,"name":"Lisinopril","dosage":"10mg","type":"Tablet","scheduledTime":"8:00 AM","status":"taken","takenTime":"8:15 AM","instructions":"Take with food",},{"id":2,"name":"Metformin","dosage":"500mg","type":"Tablet","scheduledTime":"12:00 PM","status":"taken","takenTime":"4:04 PM","instructions":"Take with lunch",},{"id":3,"name":"Atorvastatin","dosage":"20mg","type":"Tablet","scheduledTime":"10:00 AM","status":"missed","instructions":"Take with water",},];
  final Map<String, dynamic> _healthSummary = {"lastSync":"2 hours ago","steps":"4,250","stepsChange":"+12% from yesterday","heartRate":"72","heartRateChange":"+2 bpm from average","bloodPressure":"128/82","bpChange":"-5 mmHg from last week","weight":"165","weightChange":"-2 lbs this month",};
  final List<Map<String, dynamic>> _caregivers = [{"id":1,"name":"Sarah","relationship":"Daughter","phone":"+1 (555) 123-4567","avatar":"https://images.unsplash.com/photo-1603562380012-2f58e2c8ad21","semanticLabel":"Professional headshot of a middle-aged woman with shoulder-length brown hair wearing a blue blouse",},];
  
  Future<void> _handleRefresh() async {/*...*/}
  
  void _handleMedicationAction(Map<String, dynamic> medication, String action) {
    HapticFeedback.mediumImpact();
    setState(() {
      final index = _todaysMedications.indexWhere((med) => med['id'] == medication['id']);
      if (index != -1) {
        if (action == 'take') {
          _todaysMedications[index]['status'] = 'taken';
        } else if (action == 'skip') {
          _todaysMedications[index]['status'] = 'skipped';
        }
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Medication marked as ${action}n.'), duration: const Duration(seconds: 2),),);
  }

  void _handleCaregiverCall(Map<String, dynamic> caregiver) {
    HapticFeedback.lightImpact();
    showDialog(context: context, builder: (context) => AlertDialog(title: Text('Call ${caregiver['name']}?'), actions: [TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),ElevatedButton(onPressed:(){Navigator.pop(context);},child:const Text('Call'))],),);
  }

  void _handleSOSPressed() {
    HapticFeedback.heavyImpact();
    showDialog(context: context, builder: (context) => AlertDialog(title: const Text('Activate SOS?'), content: const Text('This will immediately alert your emergency contacts.'), actions: [TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),ElevatedButton(onPressed:(){Navigator.pop(context);},child:const Text('Activate'))],),);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [RefreshIndicator(onRefresh: _handleRefresh, color: AppTheme.primaryLight, child: SingleChildScrollView(physics: const AlwaysScrollableScrollPhysics(), padding: EdgeInsets.only(bottom: 12.h), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [SizedBox(height: 2.h), Padding(padding: EdgeInsets.symmetric(horizontal: 4.w), child: Row(children: [CustomIconWidget(iconName: 'medication', color: AppTheme.primaryLight, size: 24,), SizedBox(width: 2.w), Text('Today\'s Medications', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),],),), SizedBox(height: 1.h), ListView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: _todaysMedications.length, itemBuilder: (context, index) => MedicationCardWidget(medication: _todaysMedications[index], onTakeNow: () => _handleMedicationAction(_todaysMedications[index], 'take'), onSkip: () => _handleMedicationAction(_todaysMedications[index], 'skip'),),), SizedBox(height: 3.h), Padding(padding: EdgeInsets.symmetric(horizontal: 4.w), child: Row(children: [CustomIconWidget(iconName: 'favorite', color: AppTheme.secondaryLight, size: 24,), SizedBox(width: 2.w), Text('Health Overview', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,),),],),), SizedBox(height: 1.h), HealthSummaryCardWidget(healthData: _healthSummary, onViewTrends: () => {},), SizedBox(height: 3.h), CaregiverContactWidget(caregivers: _caregivers, onCall: _handleCaregiverCall,), SizedBox(height: 2.h), ],),),), SosFloatingButtonWidget(onPressed: _handleSOSPressed,), ],);
  }
}

// --- TAB 2: REMINDERS SCREEN CONTENT ---
class RemindersScreenContent extends StatefulWidget {
  final TabController tabController;
  const RemindersScreenContent({super.key, required this.tabController});

  @override
  State<RemindersScreenContent> createState() => _RemindersScreenContentState();
}

class _RemindersScreenContentState extends State<RemindersScreenContent> {
  // Mock data for the reminders page
  final List<Map<String, dynamic>> _allMedications=[{"id":1,"name":"Lisinopril","dosage":"10mg","type":"Tablet","scheduledTime":"8:00 AM","status":"taken","takenTime":"8:15 AM","instructions":"Take with food"},{"id":2,"name":"Metformin","dosage":"500mg","type":"Tablet","scheduledTime":"12:00 PM","status":"upcoming","instructions":"Take with lunch"},{"id":3,"name":"Atorvastatin","dosage":"20mg","type":"Tablet","scheduledTime":"8:00 PM","status":"upcoming","instructions":"Take with water"},{"id":4,"name":"Vitamin D3","dosage":"1000 IU","type":"Capsule","scheduledTime":"8:00 PM","status":"upcoming","instructions":"Take with dinner"},];
  final List<Map<String, dynamic>> _allAppointments=[{"id":1,"title":"Cardiology Checkup","doctorName":"Dr. Sarah Johnson","date":"2024-07-15","time":"2:30 PM","location":"Heart Care Center","isUrgent":false},{"id":2,"title":"Blood Work","doctorName":"LabCorp","date":"2024-07-22","time":"9:00 AM","location":"Downtown Clinic","isUrgent":true},];

  void _handleMedicationAction(Map<String, dynamic> medication, String action) {
    HapticFeedback.mediumImpact();
    setState(() {
      final index = _allMedications.indexWhere((med) => med['id'] == medication['id']);
      if (index != -1) {
        if (action == 'take') {
          _allMedications[index]['status'] = 'taken';
        } else if (action == 'skip') {
          _allMedications[index]['status'] = 'skipped';
        }
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Medication marked as ${action}n.'), duration: const Duration(seconds: 2),),);
  }

  void _handleAppointmentCall(Map<String, dynamic> appointment) {
    HapticFeedback.lightImpact();
    showDialog(context: context, builder: (context) => AlertDialog(title: Text('Call ${appointment['doctorName']}?'), actions: [TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),ElevatedButton(onPressed:(){Navigator.pop(context);},child:const Text('Call'))],),);
  }
  
  void _handleViewAppointmentDetails(Map<String, dynamic> appointment) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Showing details for ${appointment['title']}...'), duration: const Duration(seconds: 2),),);
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: widget.tabController,
      children: [
        ListView.builder(padding: EdgeInsets.symmetric(vertical:2.h),itemCount:_allMedications.length,itemBuilder:(context,index) {
          final med = _allMedications[index];
          return MedicationCardWidget(medication: med, onTakeNow: () => _handleMedicationAction(med, 'take'), onSkip: () => _handleMedicationAction(med, 'skip'));
        }),
        ListView.builder(padding:EdgeInsets.symmetric(vertical:2.h),itemCount:_allAppointments.length,itemBuilder:(context,index) {
          final app = _allAppointments[index];
          return AppointmentCardWidget(appointment: app, onCall: () => _handleAppointmentCall(app), onViewDetails: () => _handleViewAppointmentDetails(app));
        }),
      ],
    );
  }
}

// --- TAB 3: HEALTH SCREEN CONTENT ---
class HealthScreenContent extends StatelessWidget {
  const HealthScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("This Week's Heart Rate", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: AppTheme.textPrimaryLight,)),
          SizedBox(height: 2.h),
          SizedBox(
            height: 30.h,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)), topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)), bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (value, meta) {
                  const style = TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12);
                  Widget text;
                  switch (value.toInt()) {
                    case 0: text = const Text('Mon', style: style); break;
                    case 1: text = const Text('Tue', style: style); break;
                    case 2: text = const Text('Wed', style: style); break;
                    case 3: text = const Text('Thu', style: style); break;
                    case 4: text = const Text('Fri', style: style); break;
                    case 5: text = const Text('Sat', style: style); break;
                    case 6: text = const Text('Sun', style: style); break;
                    default: text = const Text('', style: style); break;
                  }
                  return SideTitleWidget(axisSide: meta.axisSide, child: text);
                }))),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(spots: const [FlSpot(0, 70), FlSpot(1, 72), FlSpot(2, 75), FlSpot(3, 71), FlSpot(4, 69), FlSpot(5, 73), FlSpot(6, 74)], isCurved: true, color: AppTheme.primaryLight, barWidth: 5, isStrokeCapRound: true, dotData: FlDotData(show: false), belowBarData: BarAreaData(show: true, color: AppTheme.primaryLight.withOpacity(0.3)))
                ],
              ),
            ),
          ),
          SizedBox(height: 4.h),
          HealthSummaryCardWidget(healthData: const {"lastSync":"Just now","steps":"5,120","stepsChange":"+5% from yesterday","heartRate":"74","heartRateChange":"+1 bpm from average","bloodPressure":"125/80","bpChange":"-3 mmHg from last week",}, onViewTrends: (){},),
        ],
      ),
    );
  }
}

// --- TAB 4: CONNECT SCREEN CONTENT ---
class ConnectScreenContent extends StatelessWidget {
  const ConnectScreenContent({super.key});

  final List<Map<String, dynamic>> _allCaregivers = const [
    {"id": 1, "name": "Sarah", "relationship": "Daughter", "phone": "+1 (555) 123-4567", "avatar": "https://images.unsplash.com/photo-1603562380012-2f58e2c8ad21"},
    {"id": 2, "name": "Dr. Smith", "relationship": "Primary Care", "phone": "+1 (555) 987-6543", "avatar": "https://images.unsplash.com/photo-1666887360541-e9a3cec344be"},
    {"id": 3, "name": "Maria", "relationship": "Caregiver", "phone": "+1 (555) 456-7890", "avatar": "https://images.unsplash.com/photo-1622567182060-95c7dcf6a2f3"},
  ];

  void _handleCaregiverCall(BuildContext context, Map<String, dynamic> caregiver) {
    HapticFeedback.lightImpact();
    showDialog(context: context, builder: (context) => AlertDialog(title: Text('Call ${caregiver['name']}?'), actions: [TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Cancel')),ElevatedButton(onPressed:(){Navigator.pop(context);},child:const Text('Call'))],),);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: _allCaregivers.length,
      itemBuilder: (context, index) {
        final caregiver = _allCaregivers[index];
        return Card(
          margin: EdgeInsets.only(bottom: 2.h),
          child: ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(caregiver['avatar']), radius: 25,),
            title: Text(caregiver['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(caregiver['relationship']),
            trailing: IconButton(icon: Icon(Icons.call, color: AppTheme.primaryLight), onPressed: () => _handleCaregiverCall(context, caregiver),),
          ),
        );
      },
    );
  }
}
