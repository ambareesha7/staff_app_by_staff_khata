import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:staff_app_by_staff_khata/database/app_database.dart';
import 'package:staff_app_by_staff_khata/models/attendance_entry.dart';
import 'package:staff_app_by_staff_khata/models/salary_slip_model.dart';
import 'package:staff_app_by_staff_khata/models/staff_profile.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('saves and loads portal snapshot, updates entries, and clears session',
      () async {
    final now = DateTime(2026, 12, 10, 9, 30);
    const profile = StaffProfile(
      id: 'emp_1',
      employeeId: 'EMP-001',
      name: 'Aarav',
      role: 'Cashier',
      baseSalary: 18000,
    );

    await db.savePortalSnapshot(
      serverBaseUrl: 'https://hr.example.com',
      authToken: 'tok_abc',
      businessName: 'Apex Store',
      currencySymbol: '₹',
      themeMode: ThemeMode.dark,
      lastSyncedAt: now,
      profile: profile,
      attendance: [
        StaffAttendanceEntry(
          id: 'att_1',
          date: DateTime(2026, 12, 9),
          status: StaffAttendanceStatus.present,
          remarks: 'On time',
        ),
      ],
      salarySlips: const [
        StaffSalarySlip(
          id: 'slip_1',
          month: 11,
          year: 2026,
          netPayable: 18000,
          isPaid: true,
        ),
      ],
      advances: [
        StaffAdvanceEntry(
          id: 'adv_1',
          date: DateTime(2026, 12, 1),
          type: StaffAdvanceType.given,
          amount: 1500,
        ),
      ],
      documents: const [
        StaffDocument(
          id: 'doc_1',
          title: 'PAN Card',
          documentType: 'Identity',
          fileName: 'pan.pdf',
        ),
      ],
      leaveRequests: [
        StaffLeaveRequest(
          id: 'lv_1',
          leaveType: 'Paid Leave',
          fromDate: DateTime(2026, 12, 15),
          toDate: DateTime(2026, 12, 16),
          reason: 'Family event',
          createdAt: now,
        ),
      ],
    );

    var cached = await db.loadCachedSession();
    expect(cached, isNotNull);
    expect(cached!.profile?.name, 'Aarav');
    expect(cached.businessName, 'Apex Store');
    expect(cached.themeMode, ThemeMode.dark);
    expect(cached.attendance, hasLength(1));
    expect(cached.salarySlips, hasLength(1));
    expect(cached.advances, hasLength(1));
    expect(cached.documents, hasLength(1));
    expect(cached.leaveRequests, hasLength(1));

    await db.upsertAttendanceEntry(
      StaffAttendanceEntry(
        id: 'att_2',
        date: DateTime(2026, 12, 10),
        status: StaffAttendanceStatus.present,
      ),
    );
    await db.upsertLeaveRequest(
      StaffLeaveRequest(
        id: 'lv_2',
        leaveType: 'Sick Leave',
        fromDate: DateTime(2026, 12, 20),
        toDate: DateTime(2026, 12, 20),
        reason: 'Fever',
        createdAt: now,
      ),
    );

    cached = await db.loadCachedSession();
    expect(cached!.attendance, hasLength(2));
    expect(cached.leaveRequests, hasLength(2));

    await db.clearSessionData();
    cached = await db.loadCachedSession();
    expect(cached, isNotNull);
    expect(cached!.profile, isNull);
    expect(cached.authToken, isEmpty);
    expect(cached.themeMode, ThemeMode.dark);
    expect(cached.attendance, isEmpty);
    expect(cached.leaveRequests, isEmpty);
  });
}
