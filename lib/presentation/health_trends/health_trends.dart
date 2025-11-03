import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/export_options_widget.dart';
import './widgets/health_sync_setup_widget.dart';
import './widgets/metric_card_widget.dart';
import './widgets/time_selector_widget.dart';

class HealthTrends extends StatefulWidget {
  const HealthTrends({super.key});

  @override
  State<HealthTrends> createState() => _HealthTrendsState();
}

class _HealthTrendsState extends State<HealthTrends> {
  String _selectedPeriod = 'weekly';
  bool _isHealthConnected = false;
  bool _isLoading = false;
  bool _isExporting = false;
  DateTime _lastSyncTime = DateTime.now().subtract(const Duration(minutes: 15));

  // Mock health data
  final List<Map<String, dynamic>> _healthMetrics = [
    {
      "id": "heart_rate",
      "title": "Heart Rate",
      "currentValue": "72",
      "unit": "bpm",
      "trend": "stable",
      "weeklyData": [68.0, 70.0, 72.0, 71.0, 73.0, 72.0, 72.0],
      "monthlyData": [
        70.0,
        71.0,
        69.0,
        72.0,
        73.0,
        71.0,
        72.0,
        70.0,
        74.0,
        72.0,
        71.0,
        72.0,
        73.0,
        72.0,
        71.0,
        70.0,
        72.0,
        73.0,
        71.0,
        72.0,
        70.0,
        71.0,
        72.0,
        73.0,
        72.0,
        71.0,
        70.0,
        72.0,
        73.0,
        72.0
      ],
      "minValue": "68",
      "avgValue": "71",
      "maxValue": "74",
      "color": const Color(0xFFE91E63),
    },
    {
      "id": "steps",
      "title": "Daily Steps",
      "currentValue": "8,245",
      "unit": "steps",
      "trend": "up",
      "weeklyData": [7200.0, 8100.0, 7800.0, 8500.0, 8900.0, 8200.0, 8245.0],
      "monthlyData": [
        7500.0,
        7800.0,
        8100.0,
        7900.0,
        8200.0,
        8500.0,
        8300.0,
        8700.0,
        8400.0,
        8600.0,
        8200.0,
        8800.0,
        8500.0,
        8300.0,
        8600.0,
        8400.0,
        8700.0,
        8200.0,
        8500.0,
        8300.0,
        8600.0,
        8400.0,
        8200.0,
        8500.0,
        8700.0,
        8300.0,
        8600.0,
        8400.0,
        8200.0,
        8245.0
      ],
      "minValue": "7,200",
      "avgValue": "8,350",
      "maxValue": "8,900",
      "color": const Color(0xFF4CAF50),
    },
    {
      "id": "blood_pressure",
      "title": "Blood Pressure",
      "currentValue": "120/80",
      "unit": "mmHg",
      "trend": "stable",
      "weeklyData": [118.0, 120.0, 119.0, 121.0, 120.0, 119.0, 120.0],
      "monthlyData": [
        119.0,
        120.0,
        118.0,
        121.0,
        120.0,
        119.0,
        120.0,
        118.0,
        121.0,
        120.0,
        119.0,
        120.0,
        118.0,
        121.0,
        120.0,
        119.0,
        120.0,
        118.0,
        121.0,
        120.0,
        119.0,
        120.0,
        118.0,
        121.0,
        120.0,
        119.0,
        120.0,
        118.0,
        121.0,
        120.0
      ],
      "minValue": "118/78",
      "avgValue": "120/80",
      "maxValue": "121/82",
      "color": const Color(0xFF2196F3),
    },
    {
      "id": "glucose",
      "title": "Blood Glucose",
      "currentValue": "95",
      "unit": "mg/dL",
      "trend": "down",
      "weeklyData": [98.0, 96.0, 97.0, 95.0, 94.0, 96.0, 95.0],
      "monthlyData": [
        98.0,
        97.0,
        96.0,
        95.0,
        97.0,
        98.0,
        96.0,
        95.0,
        97.0,
        96.0,
        95.0,
        97.0,
        98.0,
        96.0,
        95.0,
        97.0,
        96.0,
        95.0,
        97.0,
        98.0,
        96.0,
        95.0,
        97.0,
        96.0,
        95.0,
        97.0,
        98.0,
        96.0,
        95.0,
        95.0
      ],
      "minValue": "94",
      "avgValue": "96",
      "maxValue": "98",
      "color": const Color(0xFFFF9800),
    },
  ];

  @override
  void initState() {
    super.initState();
    _checkHealthConnection();
  }

  void _checkHealthConnection() {
    // Simulate checking health app connection
    setState(() {
      _isHealthConnected = true; // Mock connected state
    });
  }

  String _getDateRange() {
    final now = DateTime.now();
    if (_selectedPeriod == 'weekly') {
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));
      return "${_formatDate(startOfWeek)} - ${_formatDate(endOfWeek)}";
    } else {
      final startOfMonth = DateTime(now.year, now.month, 1);
      final endOfMonth = DateTime(now.year, now.month + 1, 0);
      return "${_formatDate(startOfMonth)} - ${_formatDate(endOfMonth)}";
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return "${months[date.month - 1]} ${date.day}";
  }

  Future<void> _refreshData() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate data refresh
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
      _lastSyncTime = DateTime.now();
    });

    Fluttertoast.showToast(
      msg: "Health data refreshed successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _connectHealthKit() {
    // Simulate Apple Health connection
    Fluttertoast.showToast(
      msg: "Connecting to Apple Health...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isHealthConnected = true;
      });
      Fluttertoast.showToast(
        msg: "Successfully connected to Apple Health",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    });
  }

  void _connectGoogleFit() {
    // Simulate Google Fit connection
    Fluttertoast.showToast(
      msg: "Connecting to Google Fit...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isHealthConnected = true;
      });
      Fluttertoast.showToast(
        msg: "Successfully connected to Google Fit",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    });
  }

  void _showExportOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ExportOptionsWidget(
        onExportPDF: _exportToPDF,
        onShareWithCaregiver: _shareWithCaregiver,
        isExporting: _isExporting,
      ),
    );
  }

  Future<void> _exportToPDF() async {
    Navigator.of(context).pop(); // Close bottom sheet

    setState(() {
      _isExporting = true;
    });

    // Simulate PDF generation
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isExporting = false;
    });

    Fluttertoast.showToast(
      msg: "Health report exported successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  Future<void> _shareWithCaregiver() async {
    Navigator.of(context).pop(); // Close bottom sheet

    setState(() {
      _isExporting = true;
    });

    // Simulate sharing process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isExporting = false;
    });

    Fluttertoast.showToast(
      msg: "Health report shared with caregiver",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onMetricTap(Map<String, dynamic> metric) {
    // Navigate to detailed view (placeholder)
    Fluttertoast.showToast(
      msg: "Opening detailed view for ${metric['title']}",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Health Trends',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        actions: [
          if (_isHealthConnected)
            IconButton(
              onPressed: _showExportOptions,
              icon: CustomIconWidget(
                iconName: 'share',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24,
              ),
              tooltip: 'Export health data',
            ),
        ],
      ),
      body: _isHealthConnected ? _buildHealthTrendsView() : _buildSetupView(),
      floatingActionButton: _isHealthConnected
          ? FloatingActionButton(
              onPressed: _refreshData,
              backgroundColor: AppTheme.lightTheme.colorScheme.primary,
              tooltip: 'Refresh health data',
              child: _isLoading
                  ? SizedBox(
                      width: 6.w,
                      height: 6.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : CustomIconWidget(
                      iconName: 'refresh',
                      color: Colors.white,
                      size: 24,
                    ),
            )
          : null,
    );
  }

  Widget _buildSetupView() {
    return HealthSyncSetupWidget(
      onConnectHealthKit: _connectHealthKit,
      onConnectGoogleFit: _connectGoogleFit,
    );
  }

  Widget _buildHealthTrendsView() {
    return RefreshIndicator(
      onRefresh: _refreshData,
      color: AppTheme.lightTheme.colorScheme.primary,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            // Time selector
            TimeSelectorWidget(
              selectedPeriod: _selectedPeriod,
              onPeriodChanged: (period) {
                setState(() {
                  _selectedPeriod = period;
                });
              },
              dateRange: _getDateRange(),
            ),

            // Last sync info
            Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              decoration: BoxDecoration(
                color: AppTheme.successLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'sync',
                    color: AppTheme.successLight,
                    size: 16,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Last synced ${_getTimeAgo(_lastSyncTime)}',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.successLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 2.h),

            // Health metrics cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _healthMetrics.length,
              itemBuilder: (context, index) {
                final metric = _healthMetrics[index];
                final chartData = _selectedPeriod == 'weekly'
                    ? (metric['weeklyData'] as List).cast<double>()
                    : (metric['monthlyData'] as List).cast<double>();

                return MetricCardWidget(
                  title: metric['title'] as String,
                  currentValue: metric['currentValue'] as String,
                  unit: metric['unit'] as String,
                  trend: metric['trend'] as String,
                  chartData: chartData,
                  minValue: metric['minValue'] as String,
                  avgValue: metric['avgValue'] as String,
                  maxValue: metric['maxValue'] as String,
                  primaryColor: metric['color'] as Color,
                  onTap: () => _onMetricTap(metric),
                );
              },
            ),

            SizedBox(height: 10.h), // Extra space for FAB
          ],
        ),
      ),
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }
}
