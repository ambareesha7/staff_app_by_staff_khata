import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../providers/staff_app_provider.dart';
import '../theme/app_colors.dart';
import 'face_check_in_screen.dart';

class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  Future<void> _handlePunch(
    BuildContext context,
    WidgetRef ref,
    bool isCheckIn,
  ) async {
    final outcome = await Navigator.of(context).push<FaceCheckInOutcome>(
      MaterialPageRoute(
        builder: (_) => FaceCheckInScreen(isCheckIn: isCheckIn),
      ),
    );

    if (outcome == null || !context.mounted) return;

    try {
      await ref.read(staffAppProvider.notifier).submitSelfPunch(
            isCheckIn: isCheckIn,
            remarks: outcome.remarks,
            faceResult: outcome.faceResult,
            location: outcome.location,
          );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              isCheckIn
                  ? 'Checked in successfully!'
                  : 'Checked out successfully!',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: AppColors.absent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _showApplyLeaveDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final result = await showDialog<
        ({String leaveType, DateTime fromDate, DateTime toDate, String reason})>(
      context: context,
      builder: (_) => const _ApplyLeaveDialog(),
    );

    if (result == null || !context.mounted) return;

    try {
      await ref.read(staffAppProvider.notifier).submitLeaveRequest(
        leaveType: result.leaveType,
        fromDate: result.fromDate,
        toDate: result.toDate,
        reason: result.reason,
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Leave request submitted!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: AppColors.absent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final app = ref.watch(staffAppProvider);
    final profile = app.profile;
    if (profile == null) {
      return const SizedBox.shrink();
    }
    final now = DateTime.now();
    final monthLogs = app.getAttendanceForMonth(now.year, now.month);
    final today = app.todayAttendance;
    final isCurrentlyCheckedIn = today?.checkInTime != null &&
        (today!.checkOutTime == null ||
            today.checkInTime!.isAfter(today.checkOutTime!));
    final currency = app.currencySymbol;

    var presentCount = 0;
    var workedHours = 0.0;
    var otHours = 0.0;
    for (final entry in monthLogs) {
      if (entry.status == StaffAttendanceStatus.present) presentCount++;
      workedHours += entry.calculatedWorkHours;
      otHours += entry.overtimeHours;
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Welcome Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${profile.name}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${profile.role} · ${profile.department} · ID: ${profile.employeeId}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Self Check-In / Check-Out Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        "Today's Self Attendance",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: today?.status.lightColor ??
                            AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        today?.status.title ?? 'Not Punched',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                          color: today?.status.color ?? AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 16,
                  runSpacing: 6,
                  children: [
                    Text(
                      'Check-In: ${today?.checkInTime != null ? _fmtTime(today!.checkInTime!) : "--:--"}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    Text(
                      'Check-Out: ${today?.checkOutTime != null ? _fmtTime(today!.checkOutTime!) : "--:--"}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    Text(
                      'Total Working Hours: ${_fmtDuration(app.todayTotalWorkDuration)}${isCurrentlyCheckedIn ? " (Active)" : ""}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: (app.isBusy || isCurrentlyCheckedIn)
                          ? null
                          : () => _handlePunch(context, ref, true),
                      icon: const Icon(Icons.login_rounded, size: 18),
                      label: const Text('Check In'),
                    ),
                    OutlinedButton.icon(
                      onPressed: (app.isBusy || !isCurrentlyCheckedIn)
                          ? null
                          : () => _handlePunch(context, ref, false),
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: const Text('Check Out'),
                    ),
                  ],
                ),
                if (app.todayPunchLogs.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  const Divider(height: 1),
                  const SizedBox(height: 10),
                  const Text(
                    "Today's Punch Logs",
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...app.todayPunchLogs.map(
                    (log) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            log.isCheckIn
                                ? Icons.login_rounded
                                : Icons.logout_rounded,
                            size: 16,
                            color: log.isCheckIn
                                ? AppColors.present
                                : AppColors.halfDay,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${log.isCheckIn ? 'Check-In' : 'Check-Out'} · ${_fmtTimeWithSeconds(log.timestamp)}',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if ((log.locationName != null &&
                                        log.locationName!.trim().isNotEmpty) ||
                                    (log.latitude != null &&
                                        log.longitude != null))
                                  Text(
                                    (log.locationName != null &&
                                            log.locationName!
                                                .trim()
                                                .isNotEmpty)
                                        ? log.locationName!.trim()
                                        : '${log.latitude!.toStringAsFixed(4)}, ${log.longitude!.toStringAsFixed(4)}',
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                              ],
                            ),
                          ),
                          if (log.verifyType.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            Flexible(
                              fit: FlexFit.loose,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  log.verifyType,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Quick Metrics Grid (Overflow-safe Wrap)
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _statCard(
                  width: cardWidth,
                  title: 'Present This Month',
                  value: '$presentCount days',
                  color: AppColors.present,
                ),
                _statCard(
                  width: cardWidth,
                  title: 'Working Hours',
                  value: '${_fmtHours(workedHours)} hrs',
                  color: AppColors.primary,
                ),
                if (profile.isOvertimePayEnabled)
                  _statCard(
                    width: cardWidth,
                    title: 'Overtime Hours',
                    value: '${_fmtHours(otHours)} hrs',
                    color: AppColors.paidLeave,
                  ),
                _statCard(
                  width: cardWidth,
                  title: 'Advance Balance',
                  value: '$currency${_fmtAmount(app.outstandingAdvanceBalance)}',
                  color: app.outstandingAdvanceBalance > 0
                      ? AppColors.advanceDebit
                      : AppColors.creditGreen,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),

        // Leave Requests Section
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                      child: Text(
                        'Leave Requests',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonalIcon(
                      onPressed:
                          app.isBusy
                              ? null
                              : () => _showApplyLeaveDialog(context, ref),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Apply Leave'),
                    ),
                  ],
                ),
                const Divider(height: 20),
                if (app.leaveRequests.isEmpty)
                  Text(
                    'No leave requests submitted yet.',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else
                  ...app.leaveRequests.take(5).map(_buildLeaveTile),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required double width,
    required String title,
    required String value,
    required Color color,
  }) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeaveTile(StaffLeaveRequest req) {
    final (Color badgeColor, Color badgeBg, String label) = switch (req.status) {
      LeaveStatus.approved => (
          AppColors.present,
          AppColors.presentLight,
          'Approved'
        ),
      LeaveStatus.rejected => (
          AppColors.absent,
          AppColors.absentLight,
          'Rejected'
        ),
      LeaveStatus.pending => (
          AppColors.halfDay,
          AppColors.halfDayLight,
          'Pending'
        ),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${req.leaveType} (${req.daysCount}d)',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${_fmtDate(req.fromDate)} - ${_fmtDate(req.toDate)} · ${req.reason}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: badgeColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  static String _fmtTime(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static String _fmtTimeWithSeconds(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:${t.second.toString().padLeft(2, '0')}';

  static String _fmtDuration(Duration d) {
    final hours = d.inHours;
    final mins = d.inMinutes.remainder(60);
    return '${hours}h ${mins.toString().padLeft(2, '0')}m';
  }

  static String _fmtHours(double h) {
    final fixed = h.toStringAsFixed(2);
    if (fixed.endsWith('.00')) return fixed.substring(0, fixed.length - 3);
    if (fixed.endsWith('0')) return fixed.substring(0, fixed.length - 1);
    return fixed;
  }

  static String _fmtAmount(double v) =>
      v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2);
}

class _ApplyLeaveDialog extends StatefulWidget {
  const _ApplyLeaveDialog();

  @override
  State<_ApplyLeaveDialog> createState() => _ApplyLeaveDialogState();
}

class _ApplyLeaveDialogState extends State<_ApplyLeaveDialog> {
  final TextEditingController _reasonController = TextEditingController();
  String _leaveType = 'Paid Leave';
  DateTime _fromDate = DateTime.now();
  DateTime _toDate = DateTime.now();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Apply for Leave'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _leaveType,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Leave Type'),
              items: const [
                DropdownMenuItem(
                    value: 'Paid Leave', child: Text('Paid Leave')),
                DropdownMenuItem(
                    value: 'Casual Leave', child: Text('Casual Leave')),
                DropdownMenuItem(
                    value: 'Sick Leave', child: Text('Sick Leave')),
                DropdownMenuItem(
                    value: 'Unpaid Leave', child: Text('Unpaid Leave')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _leaveType = v);
              },
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _fromDate,
                      firstDate:
                          DateTime.now().subtract(const Duration(days: 30)),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null && mounted) {
                      setState(() {
                        _fromDate = picked;
                        if (_toDate.isBefore(_fromDate)) _toDate = _fromDate;
                      });
                    }
                  },
                  icon: const Icon(Icons.date_range_rounded, size: 16),
                  label: Text(
                      'From: ${HomeDashboardScreen._fmtDate(_fromDate)}'),
                ),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _toDate,
                      firstDate: _fromDate,
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null && mounted) {
                      setState(() => _toDate = picked);
                    }
                  },
                  icon: const Icon(Icons.date_range_rounded, size: 16),
                  label: Text('To: ${HomeDashboardScreen._fmtDate(_toDate)}'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _reasonController,
              decoration: const InputDecoration(
                labelText: 'Reason',
                hintText: 'Brief reason for leave',
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final reason = _reasonController.text.trim();
            if (reason.isEmpty) return;
            Navigator.pop(
              context,
              (
                leaveType: _leaveType,
                fromDate: _fromDate,
                toDate: _toDate,
                reason: reason,
              ),
            );
          },
          child: const Text('Submit Request'),
        ),
      ],
    );
  }
}
