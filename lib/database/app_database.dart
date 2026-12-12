import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../models/staff_profile.dart';
import '../models/tables.dart';

part 'app_database.g.dart';

typedef CachedPortalSnapshot = ({
  String serverBaseUrl,
  String authToken,
  String businessName,
  String currencySymbol,
  ThemeMode themeMode,
  DateTime? lastSyncedAt,
  StaffProfile? profile,
  List<StaffAttendanceEntry> attendance,
  List<StaffSalarySlip> salarySlips,
  List<StaffAdvanceEntry> advances,
  List<StaffDocument> documents,
  List<StaffLeaveRequest> leaveRequests,
});

@DriftDatabase(
  tables: [
    SessionConfigs,
    StaffProfiles,
    AttendanceEntries,
    SalarySlips,
    AdvanceEntries,
    StaffDocuments,
    LeaveRequests,
    EnrolledFaces,
    PunchLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'staff_khata_staff.db');
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final existing = await (select(
      sessionConfigs,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    await into(sessionConfigs).insertOnConflictUpdate(
      SessionConfigsCompanion(
        id: const Value(1),
        serverBaseUrl: Value(existing?.serverBaseUrl ?? ''),
        authToken: Value(existing?.authToken ?? ''),
        businessName: Value(existing?.businessName ?? 'StaffKhata'),
        currencySymbol: Value(existing?.currencySymbol ?? '₹'),
        themeMode: Value(mode == ThemeMode.dark ? 'dark' : 'light'),
        lastSyncedAt: Value(existing?.lastSyncedAt),
      ),
    );
  }

  Future<void> savePortalSnapshot({
    required String serverBaseUrl,
    required String authToken,
    required String businessName,
    required String currencySymbol,
    required ThemeMode themeMode,
    required DateTime? lastSyncedAt,
    required StaffProfile profile,
    required List<StaffAttendanceEntry> attendance,
    required List<StaffSalarySlip> salarySlips,
    required List<StaffAdvanceEntry> advances,
    required List<StaffDocument> documents,
    required List<StaffLeaveRequest> leaveRequests,
  }) async {
    await transaction(() async {
      await into(sessionConfigs).insertOnConflictUpdate(
        SessionConfigsCompanion(
          id: const Value(1),
          serverBaseUrl: Value(serverBaseUrl),
          authToken: Value(authToken),
          businessName: Value(businessName),
          currencySymbol: Value(currencySymbol),
          themeMode: Value(themeMode == ThemeMode.dark ? 'dark' : 'light'),
          lastSyncedAt: Value(lastSyncedAt),
        ),
      );

      await delete(staffProfiles).go();
      await into(staffProfiles).insert(
        StaffProfilesCompanion.insert(
          id: profile.id,
          employeeId: profile.employeeId,
          name: profile.name,
          phone: Value(profile.phone),
          role: Value(profile.role),
          department: Value(profile.department),
          salaryType: Value(profile.salaryType),
          baseSalary: Value(profile.baseSalary),
          expectedHoursPerDay: Value(profile.expectedHoursPerDay),
          shiftStart: Value(profile.shiftStart),
          shiftEnd: Value(profile.shiftEnd),
          isOvertimePayEnabled: Value(profile.isOvertimePayEnabled),
          overtimeRate: Value(profile.overtimeRate),
          joiningDate: Value(profile.joiningDate),
          dateOfBirth: Value(profile.dateOfBirth),
          email: Value(profile.email),
          gender: Value(profile.gender),
          bloodGroup: Value(profile.bloodGroup),
          aadhaarNumber: Value(profile.aadhaarNumber),
          panNumber: Value(profile.panNumber),
          address: Value(profile.address),
          bankDetails: Value(profile.bankDetails),
          emergencyContact: Value(profile.emergencyContact),
          isActive: Value(profile.isActive),
        ),
      );

      await delete(attendanceEntries).go();
      await batch((b) {
        b.insertAll(
          attendanceEntries,
          attendance.map(
            (e) => AttendanceEntriesCompanion.insert(
              id: e.id,
              date: e.date,
              status: e.status.name,
              checkInTime: Value(e.checkInTime),
              checkOutTime: Value(e.checkOutTime),
              overtimeHours: Value(e.overtimeHours),
              remarks: Value(e.remarks),
              deviceName: Value(e.deviceName),
              verifyType: Value(e.verifyType),
            ),
          ),
        );
      });

      await delete(this.salarySlips).go();
      await batch((b) {
        b.insertAll(
          this.salarySlips,
          salarySlips.map(
            (s) => SalarySlipsCompanion.insert(
              id: s.id,
              month: s.month,
              year: s.year,
              payableDays: Value(s.payableDays),
              totalDays: Value(s.totalDays),
              overtimeHours: Value(s.overtimeHours),
              baseEarnings: Value(s.baseEarnings),
              overtimeEarnings: Value(s.overtimeEarnings),
              bonuses: Value(s.bonuses),
              advanceDeductions: Value(s.advanceDeductions),
              otherDeductions: Value(s.otherDeductions),
              grossSalary: Value(s.grossSalary),
              netPayable: Value(s.netPayable),
              isPaid: Value(s.isPaid),
              paidAt: Value(s.paidAt),
              paymentMode: Value(s.paymentMode),
              referenceNumber: Value(s.referenceNumber),
            ),
          ),
        );
      });

      await delete(advanceEntries).go();
      await batch((b) {
        b.insertAll(
          advanceEntries,
          advances.map(
            (a) => AdvanceEntriesCompanion.insert(
              id: a.id,
              date: a.date,
              type: a.type.name,
              amount: a.amount,
              paymentMode: Value(a.paymentMode),
              remarks: Value(a.remarks),
            ),
          ),
        );
      });

      await delete(staffDocuments).go();
      await batch((b) {
        b.insertAll(
          staffDocuments,
          documents.map(
            (d) => StaffDocumentsCompanion.insert(
              id: d.id,
              title: d.title,
              documentType: d.documentType,
              fileName: d.fileName,
              fileUrl: Value(d.fileUrl),
              fileSizeBytes: Value(d.fileSizeBytes),
              uploadedAt: Value(d.uploadedAt),
              notes: Value(d.notes),
            ),
          ),
        );
      });

      await delete(this.leaveRequests).go();
      await batch((b) {
        b.insertAll(
          this.leaveRequests,
          leaveRequests.map(
            (l) => LeaveRequestsCompanion.insert(
              id: l.id,
              leaveType: l.leaveType,
              fromDate: l.fromDate,
              toDate: l.toDate,
              reason: l.reason,
              status: l.status.name,
              createdAt: l.createdAt,
            ),
          ),
        );
      });
    });
  }

  Future<void> upsertAttendanceEntry(StaffAttendanceEntry entry) async {
    await into(attendanceEntries).insertOnConflictUpdate(
      AttendanceEntriesCompanion.insert(
        id: entry.id,
        date: entry.date,
        status: entry.status.name,
        checkInTime: Value(entry.checkInTime),
        checkOutTime: Value(entry.checkOutTime),
        overtimeHours: Value(entry.overtimeHours),
        remarks: Value(entry.remarks),
        deviceName: Value(entry.deviceName),
        verifyType: Value(entry.verifyType),
      ),
    );
  }

  Future<void> upsertLeaveRequest(StaffLeaveRequest request) async {
    await into(leaveRequests).insertOnConflictUpdate(
      LeaveRequestsCompanion.insert(
        id: request.id,
        leaveType: request.leaveType,
        fromDate: request.fromDate,
        toDate: request.toDate,
        reason: request.reason,
        status: request.status.name,
        createdAt: request.createdAt,
      ),
    );
  }

  Future<CachedPortalSnapshot?> loadCachedSession() async {
    final config = await (select(
      sessionConfigs,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    final profileRow = await select(staffProfiles).getSingleOrNull();

    if (config == null && profileRow == null) return null;

    final attendanceRows = await (select(
      attendanceEntries,
    )..orderBy([(t) => OrderingTerm.desc(t.date)])).get();
    final slipRows =
        await (select(salarySlips)..orderBy([
              (t) => OrderingTerm.desc(t.year),
              (t) => OrderingTerm.desc(t.month),
            ]))
            .get();
    final advanceRows = await (select(
      advanceEntries,
    )..orderBy([(t) => OrderingTerm.desc(t.date)])).get();
    final documentRows = await select(staffDocuments).get();
    final leaveRows = await (select(
      leaveRequests,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();

    return (
      serverBaseUrl: config?.serverBaseUrl ?? '',
      authToken: config?.authToken ?? '',
      businessName: config?.businessName ?? 'StaffKhata',
      currencySymbol: config?.currencySymbol ?? '₹',
      themeMode: config?.themeMode == 'dark' ? ThemeMode.dark : ThemeMode.light,
      lastSyncedAt: config?.lastSyncedAt,
      profile: profileRow == null
          ? null
          : StaffProfile(
              id: profileRow.id,
              employeeId: profileRow.employeeId,
              name: profileRow.name,
              phone: profileRow.phone,
              role: profileRow.role,
              department: profileRow.department,
              salaryType: profileRow.salaryType,
              baseSalary: profileRow.baseSalary,
              expectedHoursPerDay: profileRow.expectedHoursPerDay,
              shiftStart: profileRow.shiftStart,
              shiftEnd: profileRow.shiftEnd,
              isOvertimePayEnabled: profileRow.isOvertimePayEnabled,
              overtimeRate: profileRow.overtimeRate,
              joiningDate: profileRow.joiningDate,
              dateOfBirth: profileRow.dateOfBirth,
              email: profileRow.email,
              gender: profileRow.gender,
              bloodGroup: profileRow.bloodGroup,
              aadhaarNumber: profileRow.aadhaarNumber,
              panNumber: profileRow.panNumber,
              address: profileRow.address,
              bankDetails: profileRow.bankDetails,
              emergencyContact: profileRow.emergencyContact,
              isActive: profileRow.isActive,
            ),
      attendance: attendanceRows
          .map(
            (r) => StaffAttendanceEntry(
              id: r.id,
              date: r.date,
              status: StaffAttendanceStatus.fromString(r.status),
              checkInTime: r.checkInTime,
              checkOutTime: r.checkOutTime,
              overtimeHours: r.overtimeHours,
              remarks: r.remarks,
              deviceName: r.deviceName,
              verifyType: r.verifyType,
            ),
          )
          .toList(),
      salarySlips: slipRows
          .map(
            (r) => StaffSalarySlip(
              id: r.id,
              month: r.month,
              year: r.year,
              payableDays: r.payableDays,
              totalDays: r.totalDays,
              overtimeHours: r.overtimeHours,
              baseEarnings: r.baseEarnings,
              overtimeEarnings: r.overtimeEarnings,
              bonuses: r.bonuses,
              advanceDeductions: r.advanceDeductions,
              otherDeductions: r.otherDeductions,
              grossSalary: r.grossSalary,
              netPayable: r.netPayable,
              isPaid: r.isPaid,
              paidAt: r.paidAt,
              paymentMode: r.paymentMode,
              referenceNumber: r.referenceNumber,
            ),
          )
          .toList(),
      advances: advanceRows
          .map(
            (r) => StaffAdvanceEntry(
              id: r.id,
              date: r.date,
              type: r.type == StaffAdvanceType.repaid.name
                  ? StaffAdvanceType.repaid
                  : StaffAdvanceType.given,
              amount: r.amount,
              paymentMode: r.paymentMode,
              remarks: r.remarks,
            ),
          )
          .toList(),
      documents: documentRows
          .map(
            (r) => StaffDocument(
              id: r.id,
              title: r.title,
              documentType: r.documentType,
              fileName: r.fileName,
              fileUrl: r.fileUrl,
              fileSizeBytes: r.fileSizeBytes,
              uploadedAt: r.uploadedAt,
              notes: r.notes,
            ),
          )
          .toList(),
      leaveRequests: leaveRows
          .map(
            (r) => StaffLeaveRequest(
              id: r.id,
              leaveType: r.leaveType,
              fromDate: r.fromDate,
              toDate: r.toDate,
              reason: r.reason,
              status: LeaveStatus.values.firstWhere(
                (s) => s.name == r.status,
                orElse: () => LeaveStatus.pending,
              ),
              createdAt: r.createdAt,
            ),
          )
          .toList(),
    );
  }

  Future<void> clearSessionData() async {
    await transaction(() async {
      final existing = await (select(
        sessionConfigs,
      )..where((t) => t.id.equals(1))).getSingleOrNull();
      if (existing != null) {
        await into(sessionConfigs).insertOnConflictUpdate(
          SessionConfigsCompanion(
            id: const Value(1),
            serverBaseUrl: Value(existing.serverBaseUrl),
            authToken: const Value(''),
            businessName: Value(existing.businessName),
            currencySymbol: Value(existing.currencySymbol),
            themeMode: Value(existing.themeMode),
            lastSyncedAt: const Value(null),
          ),
        );
      }
      await delete(staffProfiles).go();
      await delete(attendanceEntries).go();
      await delete(salarySlips).go();
      await delete(advanceEntries).go();
      await delete(staffDocuments).go();
      await delete(leaveRequests).go();
      await delete(punchLogs).go();
    });
  }

  Future<void> insertPunchLog({
    required String employeeId,
    required StaffPunchLog log,
  }) async {
    await into(punchLogs).insert(
      PunchLogsCompanion.insert(
        employeeId: employeeId,
        isCheckIn: log.isCheckIn,
        timestamp: log.timestamp,
        verifyType: Value(log.verifyType),
        remarks: Value(log.remarks),
        latitude: Value(log.latitude),
        longitude: Value(log.longitude),
        locationName: Value(log.locationName),
        accuracyMeters: Value(log.accuracyMeters),
        isWithinGeofence: Value(log.isWithinGeofence),
      ),
    );
  }

  Future<List<StaffPunchLog>> loadPunchLogs(String employeeId) async {
    final rows = await (select(punchLogs)
          ..where((t) => t.employeeId.equals(employeeId))
          ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
        .get();
    return rows
        .map(
          (r) => StaffPunchLog(
            isCheckIn: r.isCheckIn,
            timestamp: r.timestamp,
            verifyType: r.verifyType,
            remarks: r.remarks,
            latitude: r.latitude,
            longitude: r.longitude,
            locationName: r.locationName,
            accuracyMeters: r.accuracyMeters,
            isWithinGeofence: r.isWithinGeofence,
          ),
        )
        .toList();
  }

  Future<List<double>?> loadEnrolledFaceSignature(String employeeId) async {
    final row = await (select(enrolledFaces)
          ..where((t) => t.employeeId.equals(employeeId)))
        .getSingleOrNull();
    if (row == null) return null;
    final decoded = jsonDecode(row.signatureJson);
    if (decoded is! List) return null;
    return decoded.whereType<num>().map((e) => e.toDouble()).toList();
  }

  Future<void> saveEnrolledFaceSignature(
    String employeeId,
    List<double> signature,
  ) async {
    await into(enrolledFaces).insertOnConflictUpdate(
      EnrolledFacesCompanion.insert(
        employeeId: employeeId,
        signatureJson: jsonEncode(signature),
        enrolledAt: DateTime.now(),
      ),
    );
  }

  Future<void> deleteEnrolledFaceSignature(String employeeId) async {
    await (delete(enrolledFaces)
          ..where((t) => t.employeeId.equals(employeeId)))
        .go();
  }
}
