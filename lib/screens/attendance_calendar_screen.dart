import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../models/attendance_entry.dart';
import '../models/staff_profile.dart';
import '../providers/staff_app_provider.dart';
import '../widgets/monthly_attendance_calendar.dart';

class _AttendanceMonthNotifier extends Notifier<({int year, int month})> {
  @override
  ({int year, int month}) build() {
    final now = DateTime.now();
    return (year: now.year, month: now.month);
  }

  void previousMonth() {
    if (state.month == 1) {
      state = (year: state.year - 1, month: 12);
    } else {
      state = (year: state.year, month: state.month - 1);
    }
  }

  void nextMonth() {
    if (state.month == 12) {
      state = (year: state.year + 1, month: 1);
    } else {
      state = (year: state.year, month: state.month + 1);
    }
  }
}

final _attendanceMonthProvider =
    NotifierProvider<_AttendanceMonthNotifier, ({int year, int month})>(
  _AttendanceMonthNotifier.new,
);

class AttendanceCalendarScreen extends ConsumerWidget {
  const AttendanceCalendarScreen({super.key});

  String _monthName(int year, int month) {
    const months = [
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
      'December',
    ];
    return '${months[month - 1]} $year';
  }

  Future<void> _showDaySummary(
    BuildContext context,
    StaffProfile profile,
    DateTime date,
    StaffAttendanceEntry? entry,
  ) async {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final weekdayName = weekdays[date.weekday - 1];
    final formattedDate =
        '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    final status = entry?.status;
    final statusColor = status?.color ?? Colors.grey;
    final statusLabel = status?.title ?? 'Not Marked';

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Attendance Summary'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$weekdayName, $formattedDate',
                style: Theme.of(dialogCtx)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: status?.lightColor ??
                      Colors.grey.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: statusColor.withValues(alpha: 0.4)),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (entry == null)
                const Text(
                  'No attendance marked for this date.',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                )
              else ...[
                _kvRow(
                  'Check-In',
                  entry.checkInTime != null
                      ? _fmtTime(entry.checkInTime!)
                      : 'Not recorded',
                ),
                _kvRow(
                  'Check-Out',
                  entry.checkOutTime != null
                      ? _fmtTime(entry.checkOutTime!)
                      : 'Not recorded',
                ),
                _kvRow('Working Hours', _fmtDetailedHours(entry)),
                if (profile.isOvertimePayEnabled && entry.overtimeHours > 0)
                  _kvRow('Overtime', '${_fmtHours(entry.overtimeHours)} hrs'),
                if (entry.deviceName.isNotEmpty)
                  _kvRow('Device', entry.deviceName),
                if (entry.verifyType.isNotEmpty)
                  _kvRow('Verification', entry.verifyType),
                if (entry.remarks.trim().isNotEmpty)
                  _kvRow('Remarks', entry.remarks.trim()),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final app = ref.watch(staffAppProvider);
    final profile = app.profile;
    if (profile == null) {
      return const SizedBox.shrink();
    }
    final selected = ref.watch(_attendanceMonthProvider);
    final monthNotifier = ref.read(_attendanceMonthProvider.notifier);
    final monthRecords =
        app.getAttendanceForMonth(selected.year, selected.month);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left_rounded),
              onPressed: monthNotifier.previousMonth,
            ),
            Expanded(
              child: Text(
                _monthName(selected.year, selected.month),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right_rounded),
              onPressed: monthNotifier.nextMonth,
            ),
          ],
        ),
        const SizedBox(height: 8),
        MonthlyAttendanceCalendar(
          profile: profile,
          year: selected.year,
          month: selected.month,
          records: monthRecords,
          onDayTap: (date, entry) =>
              _showDaySummary(context, profile, date, entry),
        ),
        const SizedBox(height: 18),
        const Text(
          'Daily Punch Log',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (monthRecords.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No attendance records for this month.',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          )
        else
          ...monthRecords.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  onTap: () => _showDaySummary(context, profile, r.date, r),
                  leading: CircleAvatar(
                    backgroundColor: r.status.lightColor,
                    child: Text(
                      r.status.shortCode,
                      style: TextStyle(
                        color: r.status.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  title: Text(
                    '${r.date.day.toString().padLeft(2, '0')}/${r.date.month.toString().padLeft(2, '0')}/${r.date.year} · ${r.status.title}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    'In: ${r.checkInTime != null ? _fmtTime(r.checkInTime!) : "--"} · Out: ${r.checkOutTime != null ? _fmtTime(r.checkOutTime!) : "--"} · ${_fmtHours(r.calculatedWorkHours)} hrs',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 18),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _kvRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(label,
                style: const TextStyle(fontSize: 13, color: Colors.grey)),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  String _fmtTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  String _fmtHours(double h) {
    final fixed = h.toStringAsFixed(2);
    if (fixed.endsWith('.00')) return fixed.substring(0, fixed.length - 3);
    if (fixed.endsWith('0')) return fixed.substring(0, fixed.length - 1);
    return fixed;
  }

  String _fmtDetailedHours(StaffAttendanceEntry entry) {
    if (entry.checkInTime != null && entry.checkOutTime != null) {
      final mins = entry.checkOutTime!.difference(entry.checkInTime!).inMinutes;
      if (mins > 0) {
        final h = mins ~/ 60;
        final m = mins % 60;
        if (m > 0) {
          return '${h}h ${m}m (${_fmtHours(entry.calculatedWorkHours)}h)';
        }
        return '${h}h';
      }
    }
    return '${_fmtHours(entry.calculatedWorkHours)} hrs';
  }
}
