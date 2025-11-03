import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_export.dart';
import '../../services/models/silvercare_models.dart';
import '../../services/notification_service.dart';
import '../../services/silvercare_database_service.dart';
import './widgets/reminder_card_widget.dart';

/// Medication Reminders screen with accessibility-optimized interface
/// Displays comprehensive medication schedule for senior users
class MedicationRemindersScreen extends StatefulWidget {
  const MedicationRemindersScreen({super.key});

  @override
  State<MedicationRemindersScreen> createState() =>
      _MedicationRemindersScreenState();
}

class _MedicationRemindersScreenState extends State<MedicationRemindersScreen> {
  final _databaseService = SilverCareDatabaseService();
  final _notificationService = NotificationService();

  List<Reminder> _reminders = [];
  bool _isLoading = true;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadReminders();
    _setupRealtimeSubscription();
  }

  Future<void> _loadReminders() async {
    try {
      final remindersData = await _databaseService.getReminders();
      final reminders =
          remindersData.map((data) => Reminder.fromJson(data)).toList();

      if (mounted) {
        setState(() {
          _reminders = reminders;
          _isLoading = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load reminders: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _setupRealtimeSubscription() {
    _databaseService.subscribeToReminders((data) {
      // Reload reminders when there's an update
      _loadReminders();
    });
  }

  Future<void> _markReminderTaken(Reminder reminder) async {
    try {
      await _databaseService.markReminderEvent(reminder.id, 'TAKEN');

      // Show local notification
      await _notificationService.showMedicationReminder(
        id: reminder.id.hashCode,
        medicationName: reminder.label,
        dose: reminder.displayDose,
        scheduledTime: reminder.nextAt ?? DateTime.now(),
      );

      // Reload reminders
      await _loadReminders();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✓ ${reminder.label} marked as taken'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to mark as taken: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _markReminderSkipped(Reminder reminder) async {
    try {
      await _databaseService.markReminderEvent(reminder.id, 'SKIPPED');

      // Reload reminders
      await _loadReminders();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${reminder.label} skipped'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to skip reminder: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  List<Reminder> get _filteredReminders {
    switch (_selectedFilter) {
      case 'overdue':
        return _reminders.where((r) => r.isOverdue).toList();
      case 'today':
        final now = DateTime.now();
        return _reminders.where((r) {
          if (r.nextAt == null) return false;
          return r.nextAt!.day == now.day &&
              r.nextAt!.month == now.month &&
              r.nextAt!.year == now.year;
        }).toList();
      case 'medication':
        return _reminders.where((r) => r.type == 'MEDICATION').toList();
      case 'appointment':
        return _reminders.where((r) => r.type == 'APPOINTMENT').toList();
      default:
        return _reminders;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Medication Reminders',
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2E7D32),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Manage your daily medications',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showAddReminderDialog(),
                    icon: const Icon(
                      Icons.add_circle,
                      color: Color(0xFF4CAF50),
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),

            // Filter Chips
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildFilterChip('all', 'All', Icons.list),
                  _buildFilterChip('overdue', 'Overdue', Icons.warning),
                  _buildFilterChip('today', 'Today', Icons.today),
                  _buildFilterChip(
                      'medication', 'Medications', Icons.medication),
                  _buildFilterChip(
                      'appointment', 'Appointments', Icons.calendar_today),
                ],
              ),
            ),

            // Content
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _filteredReminders.isEmpty
                      ? _buildEmptyState()
                      : RefreshIndicator(
                          onRefresh: _loadReminders,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(20),
                            itemCount: _filteredReminders.length,
                            itemBuilder: (context, index) {
                              final reminder = _filteredReminders[index];
                              return ReminderCardWidget(
                                reminder: reminder,
                                onTaken: () => _markReminderTaken(reminder),
                                onSkipped: () => _markReminderSkipped(reminder),
                                onEdit: () => _showEditReminderDialog(reminder),
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String value, String label, IconData icon) {
    final isSelected = _selectedFilter == value;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16),
            const SizedBox(width: 6),
            Text(label),
          ],
        ),
        onSelected: (selected) {
          setState(() => _selectedFilter = value);
        },
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFF4CAF50).withAlpha(26),
        checkmarkColor: const Color(0xFF4CAF50),
        side: BorderSide(
          color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.medication_outlined,
              size: 40,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            _selectedFilter == 'all'
                ? 'No reminders yet'
                : 'No $_selectedFilter reminders',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedFilter == 'all'
                ? 'Tap the + button to add your first reminder'
                : 'Try changing the filter or add new reminders',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _showAddReminderDialog(),
            icon: const Icon(Icons.add),
            label: const Text('Add Reminder'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddReminderDialog() {
    // Implement add reminder dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Reminder'),
        content:
            const Text('Reminder creation dialog will be implemented here'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditReminderDialog(Reminder reminder) {
    // Implement edit reminder dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit ${reminder.label}'),
        content: const Text('Reminder editing dialog will be implemented here'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
