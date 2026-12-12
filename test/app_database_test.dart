import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:staff_app_by_staff_khata/database/app_database.dart';
import 'package:staff_app_by_staff_khata/models/attendance_entry.dart';
import 'package:staff_app_by_staff_khata/models/salary_slip_model.dart';
import 'package:staff_app_by_staff_khata/models/staff_profile.dart';
import 'package:staff_app_by_staff_khata/services/location_service.dart';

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

  test('persists and loads check-in and check-out punch logs', () async {
    final t1 = DateTime(2026, 12, 12, 9, 0);
    final t2 = DateTime(2026, 12, 12, 18, 0);

    await db.insertPunchLog(
      employeeId: 'EMP-001',
      log: StaffPunchLog(
        isCheckIn: true,
        timestamp: t1,
        verifyType: 'Face Recognition',
        remarks: 'Morning shift',
        latitude: 12.9716,
        longitude: 77.5946,
        locationName: 'MG Road, Bengaluru',
        accuracyMeters: 10.0,
        isWithinGeofence: true,
      ),
    );
    await db.insertPunchLog(
      employeeId: 'EMP-001',
      log: StaffPunchLog(
        isCheckIn: false,
        timestamp: t2,
        verifyType: 'Face Recognition',
        remarks: 'Evening out',
        latitude: 12.9720,
        longitude: 77.5950,
        locationName: 'Indiranagar, Bengaluru',
        accuracyMeters: 15.0,
        isWithinGeofence: true,
      ),
    );

    final logs = await db.loadPunchLogs('EMP-001');
    expect(logs, hasLength(2));
    expect(logs[0].isCheckIn, isTrue);
    expect(logs[0].verifyType, 'Face Recognition');
    expect(logs[0].latitude, 12.9716);
    expect(logs[0].locationName, 'MG Road, Bengaluru');
    expect(logs[0].isWithinGeofence, isTrue);
    expect(logs[1].isCheckIn, isFalse);
    expect(logs[1].remarks, 'Evening out');
    expect(logs[1].longitude, 77.5950);
    expect(logs[1].locationName, 'Indiranagar, Bengaluru');
  });

  test('LocationService computes geofence distance accurately', () {
    const office = GeofenceConfig(
      latitude: 12.9716,
      longitude: 77.5946,
      radiusMeters: 200,
    );

    final inside = LocationService.buildLocationData(
      latitude: 12.9720,
      longitude: 77.5948,
      geofence: office,
    );
    expect(inside.isWithinGeofence, isTrue);
    expect(inside.distanceFromOfficeMeters, lessThan(100));

    final outside = LocationService.buildLocationData(
      latitude: 12.9800,
      longitude: 77.6000,
      geofence: office,
    );
    expect(outside.isWithinGeofence, isFalse);
    expect(outside.distanceFromOfficeMeters, greaterThan(200));
  });
}
