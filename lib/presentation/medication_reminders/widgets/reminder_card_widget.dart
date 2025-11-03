import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../services/models/silvercare_models.dart';

class ReminderCardWidget extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback? onTaken;
  final VoidCallback? onSkipped;
  final VoidCallback? onEdit;

  const ReminderCardWidget({
    super.key,
    required this.reminder,
    this.onTaken,
    this.onSkipped,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isOverdue = reminder.isOverdue;
    final lastEvent =
        reminder.events?.isNotEmpty == true ? reminder.events!.first : null;
    final isCompleted = lastEvent?.isTaken == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isOverdue ? Colors.red[300]! : Colors.grey[200]!,
          width: isOverdue ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                // Medication Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? Colors.green[100]
                        : isOverdue
                            ? Colors.red[100]
                            : const Color(0xFF4CAF50).withAlpha(26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    reminder.type == 'MEDICATION'
                        ? Icons.medication
                        : reminder.type == 'APPOINTMENT'
                            ? Icons.calendar_today
                            : Icons.notification_important,
                    color: isCompleted
                        ? Colors.green[700]
                        : isOverdue
                            ? Colors.red[700]
                            : const Color(0xFF4CAF50),
                    size: 24,
                  ),
                ),

                const SizedBox(width: 16),

                // Medication Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reminder.label,
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF212121),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reminder.displayDose,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),

                // Status Badge
                if (isCompleted)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Taken',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.green[700],
                      ),
                    ),
                  )
                else if (lastEvent?.isSkipped == true)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Skipped',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange[700],
                      ),
                    ),
                  )
                else if (isOverdue)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Overdue',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.red[700],
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 16),

            // Time and Schedule Info
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 8),
                Text(
                  reminder.nextAt != null
                      ? _formatTime(reminder.nextAt!)
                      : 'Schedule not set',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isOverdue ? Colors.red[700] : Colors.grey[700],
                  ),
                ),
                if (isOverdue && reminder.nextAt != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    '(${_getOverdueText(reminder.nextAt!)})',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.red[600],
                    ),
                  ),
                ],
              ],
            ),

            // Additional Info for Appointments
            if (reminder.type == 'APPOINTMENT' && reminder.dose != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Colors.blue[700],
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        reminder.dose!,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Colors.blue[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Action Buttons
            if (!isCompleted && reminder.type == 'MEDICATION')
              Row(
                children: [
                  // Take Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onTaken,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.check, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            'Mark Taken',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Skip Button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onSkipped,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[400]!),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.close, size: 18, color: Colors.grey[700]),
                          const SizedBox(width: 8),
                          Text(
                            'Skip',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            else if (reminder.type == 'APPOINTMENT' || isCompleted)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onEdit,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF4CAF50)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.edit,
                          size: 18, color: Color(0xFF4CAF50)),
                      const SizedBox(width: 8),
                      Text(
                        isCompleted ? 'View Details' : 'Edit Reminder',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF4CAF50),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (dateTime.day == now.day) {
      return 'Today at ${_formatTimeOnly(dateTime)}';
    } else if (dateTime.day == now.day + 1) {
      return 'Tomorrow at ${_formatTimeOnly(dateTime)}';
    } else {
      return '${dateTime.day}/${dateTime.month} at ${_formatTimeOnly(dateTime)}';
    }
  }

  String _formatTimeOnly(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }

  String _getOverdueText(DateTime scheduledTime) {
    final now = DateTime.now();
    final difference = now.difference(scheduledTime);

    if (difference.inHours >= 24) {
      final days = difference.inDays;
      return '$days day${days > 1 ? 's' : ''} overdue';
    } else if (difference.inHours >= 1) {
      final hours = difference.inHours;
      return '$hours hour${hours > 1 ? 's' : ''} overdue';
    } else {
      final minutes = difference.inMinutes;
      return '$minutes minute${minutes > 1 ? 's' : ''} overdue';
    }
  }
}
