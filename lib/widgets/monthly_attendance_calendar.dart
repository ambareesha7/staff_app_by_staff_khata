import 'package:material_ui/material_ui.dart';
import '../models/attendance_entry.dart';
import '../models/staff_profile.dart';
import '../theme/app_colors.dart';

class MonthlyAttendanceCalendar extends StatelessWidget {
  final StaffProfile profile;
  final int year;
  final int month;
  final List<StaffAttendanceEntry> records;
  final void Function(DateTime date, StaffAttendanceEntry? entry)? onDayTap;

  const MonthlyAttendanceCalendar({
    super.key,
    required this.profile,
    required this.year,
    required this.month,
    required this.records,
    this.onDayTap,
  });

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final firstDayWeekday = DateTime(year, month, 1).weekday;
    const totalCells = 42;

    var present = 0;
    var halfDay = 0;
    var absent = 0;
    var leaves = 0;
    var weeklyOff = 0;
    var totalWorkingHours = 0.0;
    var totalOvertimeHours = 0.0;

    final dayMap = <int, StaffAttendanceEntry>{};
    for (final r in records) {
      if (r.date.year == year && r.date.month == month) {
        dayMap[r.date.day] = r;
        totalWorkingHours += r.calculatedWorkHours;
        totalOvertimeHours += r.overtimeHours;
        switch (r.status) {
          case StaffAttendanceStatus.present:
            present++;
          case StaffAttendanceStatus.halfDay:
            halfDay++;
          case StaffAttendanceStatus.absent:
            absent++;
          case StaffAttendanceStatus.paidLeave:
          case StaffAttendanceStatus.holiday:
            leaves++;
          case StaffAttendanceStatus.weeklyOff:
            weeklyOff++;
        }
      }
    }

    String formatHours(double h) {
      final fixed = h.toStringAsFixed(2);
      if (fixed.endsWith('.00')) return fixed.substring(0, fixed.length - 3);
      if (fixed.endsWith('0')) return fixed.substring(0, fixed.length - 1);
      return fixed;
    }

    String formatCompactHours(double h) {
      final rounded = double.parse(h.toStringAsFixed(1));
      return rounded == rounded.roundToDouble()
          ? rounded.toInt().toString()
          : rounded.toStringAsFixed(1);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.15),
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceAround,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _metricChip('Present', '$present', AppColors.present,
                        AppColors.presentLight),
                    _metricChip('Half Day', '$halfDay', AppColors.halfDay,
                        AppColors.halfDayLight),
                    _metricChip('Absent', '$absent', AppColors.absent,
                        AppColors.absentLight),
                    _metricChip('Leaves', '$leaves', AppColors.paidLeave,
                        AppColors.paidLeaveLight),
                    _metricChip('Off', '$weeklyOff', AppColors.weeklyOff,
                        AppColors.weeklyOffLight),
                  ],
                ),
              ),
              const Divider(height: 16),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 2,
                      children: [
                        const Icon(Icons.schedule,
                            size: 15, color: AppColors.primary),
                        const SizedBox(width: 6),
                        Text(
                          'Total Working Hours: ',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${formatHours(totalWorkingHours)} hrs',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                        ),
                      ],
                    ),
                    if (profile.isOvertimePayEnabled && totalOvertimeHours > 0)
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Icon(Icons.more_time,
                              size: 15, color: AppColors.paidLeave),
                          const SizedBox(width: 4),
                          Text(
                            'OT: ${formatHours(totalOvertimeHours)} hrs',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.paidLeave,
                                ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _WeekdayLabel('Mon'),
            _WeekdayLabel('Tue'),
            _WeekdayLabel('Wed'),
            _WeekdayLabel('Thu'),
            _WeekdayLabel('Fri'),
            _WeekdayLabel('Sat'),
            _WeekdayLabel('Sun', isSunday: true),
          ],
        ),
        const SizedBox(height: 6),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.78,
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
          ),
          itemCount: totalCells,
          itemBuilder: (context, index) {
            final dayOffset = firstDayWeekday - 1;
            final dayNumber = index - dayOffset + 1;
            if (dayNumber < 1 || dayNumber > daysInMonth) {
              return const SizedBox.shrink();
            }

            final record = dayMap[dayNumber];
            final status = record?.status;
            return InkWell(
              onTap: onDayTap != null
                  ? () => onDayTap!(DateTime(year, month, dayNumber), record)
                  : null,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                decoration: BoxDecoration(
                  color: status != null
                      ? status.lightColor
                      : Theme.of(context).dividerColor.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: status != null
                        ? status.color.withValues(alpha: 0.4)
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$dayNumber',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: status?.color ??
                            Theme.of(context).textTheme.bodySmall?.color,
                      ),
                    ),
                    if (status != null) ...[
                      const SizedBox(height: 1),
                      Text(
                        status.shortCode,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: status.color,
                        ),
                      ),
                    ],
                    if (record != null && record.calculatedWorkHours > 0) ...[
                      const SizedBox(height: 1),
                      Text(
                        '${formatCompactHours(record.calculatedWorkHours)}h',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 8.5,
                          fontWeight: FontWeight.w600,
                          color: status?.color ??
                              Theme.of(context).textTheme.bodySmall?.color,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _metricChip(String label, String value, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekdayLabel extends StatelessWidget {
  final String text;
  final bool isSunday;

  const _WeekdayLabel(this.text, {this.isSunday = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: isSunday
            ? AppColors.absent
            : Theme.of(context).textTheme.bodySmall?.color,
      ),
    );
  }
}
