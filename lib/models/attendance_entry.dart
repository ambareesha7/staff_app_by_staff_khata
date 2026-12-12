import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

enum StaffAttendanceStatus {
  present('Present', 'P', AppColors.present, AppColors.presentLight),
  halfDay('Half Day', 'HD', AppColors.halfDay, AppColors.halfDayLight),
  absent('Absent', 'A', AppColors.absent, AppColors.absentLight),
  paidLeave('Paid Leave', 'PL', AppColors.paidLeave, AppColors.paidLeaveLight),
  weeklyOff('Weekly Off', 'WO', AppColors.weeklyOff, AppColors.weeklyOffLight),
  holiday('Holiday', 'H', AppColors.holiday, AppColors.holidayLight);

  final String title;
  final String shortCode;
  final Color color;
  final Color lightColor;

  const StaffAttendanceStatus(
    this.title,
    this.shortCode,
    this.color,
    this.lightColor,
  );

  static StaffAttendanceStatus fromString(String value) {
    final norm = value.trim().toLowerCase();
    return StaffAttendanceStatus.values.firstWhere(
      (s) =>
          s.name.toLowerCase() == norm ||
          s.shortCode.toLowerCase() == norm ||
          s.title.toLowerCase() == norm,
      orElse: () => StaffAttendanceStatus.present,
    );
  }
}

class StaffAttendanceEntry {
  final String id;
  final DateTime date;
  final StaffAttendanceStatus status;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final double overtimeHours;
  final String remarks;
  final String deviceName;
  final String verifyType;

  const StaffAttendanceEntry({
    required this.id,
    required this.date,
    required this.status,
    this.checkInTime,
    this.checkOutTime,
    this.overtimeHours = 0.0,
    this.remarks = '',
    this.deviceName = '',
    this.verifyType = '',
  });

  double get calculatedWorkHours {
    if (checkInTime != null && checkOutTime != null) {
      final mins = checkOutTime!.difference(checkInTime!).inMinutes;
      if (mins > 0) return mins / 60.0;
    }
    switch (status) {
      case StaffAttendanceStatus.present:
        return 8.0;
      case StaffAttendanceStatus.halfDay:
        return 4.0;
      default:
        return 0.0;
    }
  }

  factory StaffAttendanceEntry.fromJson(Map<String, dynamic> json) {
    final rawDate = (json['date'] ?? json['checkInTime'] ?? json['timestamp'] ?? '')
        .toString();
    final parsedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
    final normalizedDate =
        DateTime(parsedDate.year, parsedDate.month, parsedDate.day);

    DateTime? parseOptTime(dynamic val) {
      if (val == null || val.toString().trim().isEmpty) return null;
      return DateTime.tryParse(val.toString().trim());
    }

    return StaffAttendanceEntry(
      id: (json['id'] ?? normalizedDate.toIso8601String()).toString(),
      date: normalizedDate,
      status: StaffAttendanceStatus.fromString(
        (json['status'] ?? 'present').toString(),
      ),
      checkInTime: parseOptTime(json['checkInTime'] ?? json['checkIn']),
      checkOutTime: parseOptTime(json['checkOutTime'] ?? json['checkOut']),
      overtimeHours: (json['overtimeHours'] as num?)?.toDouble() ?? 0.0,
      remarks: (json['remarks'] ?? '').toString(),
      deviceName: (json['device_name'] ?? json['deviceName'] ?? '').toString(),
      verifyType: (json['verify_type'] ?? json['verifyType'] ?? '').toString(),
    );
  }
}

class StaffPunchLog {
  final bool isCheckIn;
  final DateTime timestamp;
  final String verifyType;
  final String remarks;
  final double? latitude;
  final double? longitude;
  final String? locationName;
  final double? accuracyMeters;
  final bool? isWithinGeofence;

  const StaffPunchLog({
    required this.isCheckIn,
    required this.timestamp,
    this.verifyType = '',
    this.remarks = '',
    this.latitude,
    this.longitude,
    this.locationName,
    this.accuracyMeters,
    this.isWithinGeofence,
  });
}
