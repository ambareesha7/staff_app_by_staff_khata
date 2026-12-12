import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../database/app_database.dart';
import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../models/staff_profile.dart';
import '../services/face_recognition_service.dart';
import '../services/location_service.dart';
import '../services/staff_api_service.dart';

final staffApiServiceProvider = Provider<StaffApiService>((ref) {
  return StaffApiService();
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

class StaffAppState {
  final String serverBaseUrl;
  final String authToken;
  final String businessName;
  final String currencySymbol;
  final ThemeMode themeMode;

  final StaffProfile? profile;
  final List<StaffAttendanceEntry> attendance;
  final List<StaffSalarySlip> salarySlips;
  final List<StaffAdvanceEntry> advances;
  final List<StaffDocument> documents;
  final List<StaffLeaveRequest> leaveRequests;
  final List<StaffPunchLog> punchLogs;

  final bool isBusy;
  final DateTime? lastSyncedAt;

  const StaffAppState({
    this.serverBaseUrl = '',
    this.authToken = '',
    this.businessName = 'StaffKhata',
    this.currencySymbol = '₹',
    this.themeMode = ThemeMode.light,
    this.profile,
    this.attendance = const [],
    this.salarySlips = const [],
    this.advances = const [],
    this.documents = const [],
    this.leaveRequests = const [],
    this.punchLogs = const [],
    this.isBusy = false,
    this.lastSyncedAt,
  });

  bool get isAuthenticated => profile != null;

  double get outstandingAdvanceBalance {
    var balance = 0.0;
    for (final a in advances) {
      if (a.type == StaffAdvanceType.given) {
        balance += a.amount;
      } else {
        balance -= a.amount;
      }
    }
    return balance;
  }

  int get pendingLeavesCount =>
      leaveRequests.where((l) => l.status == LeaveStatus.pending).length;

  List<StaffAttendanceEntry> getAttendanceForMonth(int year, int month) {
    return attendance
        .where((e) => e.date.year == year && e.date.month == month)
        .toList();
  }

  StaffAttendanceEntry? get todayAttendance {
    final now = DateTime.now();
    for (final e in attendance) {
      if (e.date.year == now.year &&
          e.date.month == now.month &&
          e.date.day == now.day) {
        return e;
      }
    }
    return null;
  }

  List<StaffPunchLog> get todayPunchLogs {
    final now = DateTime.now();
    final logs = punchLogs
        .where((l) =>
            l.timestamp.year == now.year &&
            l.timestamp.month == now.month &&
            l.timestamp.day == now.day)
        .toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    if (logs.isNotEmpty) return logs;

    final today = todayAttendance;
    if (today == null) return const [];
    final fallback = <StaffPunchLog>[];
    if (today.checkInTime != null) {
      fallback.add(StaffPunchLog(
        isCheckIn: true,
        timestamp: today.checkInTime!,
        verifyType: today.verifyType,
        remarks: today.remarks,
      ));
    }
    if (today.checkOutTime != null) {
      fallback.add(StaffPunchLog(
        isCheckIn: false,
        timestamp: today.checkOutTime!,
        verifyType: today.verifyType,
        remarks: today.remarks,
      ));
    }
    fallback.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return fallback;
  }

  Duration get todayTotalWorkDuration {
    final logs = todayPunchLogs;
    var total = Duration.zero;
    DateTime? openCheckIn;
    for (final log in logs) {
      if (log.isCheckIn) {
        openCheckIn ??= log.timestamp;
      } else if (openCheckIn != null) {
        if (log.timestamp.isAfter(openCheckIn)) {
          total += log.timestamp.difference(openCheckIn);
        }
        openCheckIn = null;
      }
    }
    return total;
  }

  StaffAppState copyWith({
    String? serverBaseUrl,
    String? authToken,
    String? businessName,
    String? currencySymbol,
    ThemeMode? themeMode,
    StaffProfile? profile,
    bool clearProfile = false,
    List<StaffAttendanceEntry>? attendance,
    List<StaffSalarySlip>? salarySlips,
    List<StaffAdvanceEntry>? advances,
    List<StaffDocument>? documents,
    List<StaffLeaveRequest>? leaveRequests,
    List<StaffPunchLog>? punchLogs,
    bool? isBusy,
    DateTime? lastSyncedAt,
    bool clearLastSyncedAt = false,
  }) {
    return StaffAppState(
      serverBaseUrl: serverBaseUrl ?? this.serverBaseUrl,
      authToken: authToken ?? this.authToken,
      businessName: businessName ?? this.businessName,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      themeMode: themeMode ?? this.themeMode,
      profile: clearProfile ? null : (profile ?? this.profile),
      attendance: attendance ?? this.attendance,
      salarySlips: salarySlips ?? this.salarySlips,
      advances: advances ?? this.advances,
      documents: documents ?? this.documents,
      leaveRequests: leaveRequests ?? this.leaveRequests,
      punchLogs: punchLogs ?? this.punchLogs,
      isBusy: isBusy ?? this.isBusy,
      lastSyncedAt:
          clearLastSyncedAt ? null : (lastSyncedAt ?? this.lastSyncedAt),
    );
  }
}

class StaffAppNotifier extends Notifier<StaffAppState> {
  static const demoServerUrl = 'demo://local';
  bool _hasUserMutated = false;
  List<double>? _lastCheckInFaceSignature;

  bool get _isDemoSession => state.serverBaseUrl == demoServerUrl;

  @override
  StaffAppState build() {
    Future.microtask(hydrateFromCache);
    return const StaffAppState();
  }

  StaffApiService get _apiService => ref.read(staffApiServiceProvider);
  AppDatabase get _db => ref.read(appDatabaseProvider);

  Future<void> hydrateFromCache() async {
    try {
      final cached = await _db.loadCachedSession();
      if (cached == null || _hasUserMutated || !ref.mounted) return;
      final cachedLogs = cached.profile != null
          ? await _db.loadPunchLogs(cached.profile!.employeeId)
          : const <StaffPunchLog>[];
      if (_hasUserMutated || !ref.mounted) return;
      state = state.copyWith(
        serverBaseUrl: cached.serverBaseUrl,
        authToken: cached.authToken,
        businessName: cached.businessName,
        currencySymbol: cached.currencySymbol,
        themeMode: cached.themeMode,
        lastSyncedAt: cached.lastSyncedAt,
        profile: cached.profile,
        attendance: cached.attendance,
        salarySlips: cached.salarySlips,
        advances: cached.advances,
        documents: cached.documents,
        leaveRequests: cached.leaveRequests,
        punchLogs: cachedLogs,
      );
    } catch (_) {
      // Ignore cache read failures so the user can still sign in normally.
    }
  }

  void toggleTheme() {
    _hasUserMutated = true;
    final nextMode =
        state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    state = state.copyWith(themeMode: nextMode);
    unawaited(_db.saveThemeMode(nextMode));
  }

  Future<void> login({
    required String serverUrl,
    required String employeeId,
    String pin = '',
  }) async {
    _hasUserMutated = true;
    state = state.copyWith(isBusy: true);
    try {
      final bundle = await _apiService.loginAndFetchPortal(
        baseUrl: serverUrl,
        identifier: employeeId,
        pin: pin,
      );
      final normalizedUrl = serverUrl.trim().replaceAll(RegExp(r'/+$'), '');
      final nextState = _applyBundle(
        state.copyWith(serverBaseUrl: normalizedUrl),
        bundle,
      );
      state = nextState;
      await _persistSnapshot(nextState);
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  Future<void> loginWithDummyData() async {
    _hasUserMutated = true;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    DateTime monthDay(int day) {
      final maxDay = DateTime(now.year, now.month + 1, 0).day;
      final clamped = day.clamp(1, maxDay);
      return DateTime(now.year, now.month, clamped);
    }

    final dummyAttendance = <StaffAttendanceEntry>[
      for (var d = 1; d < today.day && d <= 12; d++)
        if (monthDay(d).weekday == DateTime.sunday)
          StaffAttendanceEntry(
            id: 'demo_att_$d',
            date: monthDay(d),
            status: StaffAttendanceStatus.weeklyOff,
          )
        else if (d == 4)
          StaffAttendanceEntry(
            id: 'demo_att_$d',
            date: monthDay(d),
            status: StaffAttendanceStatus.halfDay,
            checkInTime: DateTime(now.year, now.month, d, 9, 15),
            checkOutTime: DateTime(now.year, now.month, d, 13, 30),
            remarks: 'Half day leave',
          )
        else if (d == 8)
          StaffAttendanceEntry(
            id: 'demo_att_$d',
            date: monthDay(d),
            status: StaffAttendanceStatus.paidLeave,
            remarks: 'Personal work',
          )
        else
          StaffAttendanceEntry(
            id: 'demo_att_$d',
            date: monthDay(d),
            status: StaffAttendanceStatus.present,
            checkInTime: DateTime(now.year, now.month, d, 9, 0),
            checkOutTime: DateTime(
              now.year,
              now.month,
              d,
              d.isEven ? 19 : 18,
              0,
            ),
            overtimeHours: d.isEven ? 1.0 : 0.0,
            deviceName: 'Main Gate Biometric',
            verifyType: 'Fingerprint',
          ),
    ];

    final prevMonth = now.month == 1 ? 12 : now.month - 1;
    final prevMonthYear = now.month == 1 ? now.year - 1 : now.year;

    final nextState = state.copyWith(
      serverBaseUrl: demoServerUrl,
      authToken: 'demo_token',
      businessName: 'Apex Retail Store (Demo)',
      currencySymbol: '₹',
      lastSyncedAt: now,
      profile: StaffProfile(
        id: 'demo_emp_101',
        employeeId: 'EMP-101',
        name: 'Rahul Sharma',
        phone: '9876543210',
        role: 'Store Supervisor',
        department: 'Operations',
        salaryType: 'Monthly',
        baseSalary: 24000,
        expectedHoursPerDay: 8.0,
        shiftStart: '09:00',
        shiftEnd: '18:00',
        isOvertimePayEnabled: true,
        overtimeRate: 150,
        joiningDate: DateTime(2024, 3, 15),
        email: 'rahul.sharma@example.com',
        gender: 'Male',
        bloodGroup: 'O+',
        aadhaarNumber: '123456789012',
        panNumber: 'ABCDE1234F',
        address: '42 MG Road, Bengaluru',
        bankDetails: 'HDFC Bank · A/C 1234',
        emergencyContact: '9123456780',
        isActive: true,
      ),
      attendance: dummyAttendance,
      salarySlips: [
        StaffSalarySlip(
          id: 'demo_slip_1',
          month: prevMonth,
          year: prevMonthYear,
          payableDays: 28,
          totalDays: 30,
          overtimeHours: 6,
          baseEarnings: 24000,
          overtimeEarnings: 900,
          bonuses: 500,
          advanceDeductions: 1000,
          grossSalary: 25400,
          netPayable: 24400,
          isPaid: true,
          paidAt: DateTime(now.year, now.month, 2),
          paymentMode: 'UPI',
          referenceNumber: 'UTR99887766',
        ),
      ],
      advances: [
        StaffAdvanceEntry(
          id: 'demo_adv_1',
          date: DateTime(prevMonthYear, prevMonth, 12),
          type: StaffAdvanceType.given,
          amount: 3000,
          paymentMode: 'Cash',
          remarks: 'Medical expense',
        ),
        StaffAdvanceEntry(
          id: 'demo_adv_2',
          date: DateTime(now.year, now.month, 2),
          type: StaffAdvanceType.repaid,
          amount: 1000,
          paymentMode: 'Salary Deduction',
          remarks: 'Recovered in payslip',
        ),
      ],
      documents: const [
        StaffDocument(
          id: 'demo_doc_1',
          title: 'Aadhaar Card',
          documentType: 'Identity',
          fileName: 'aadhaar_rahul.pdf',
          fileSizeBytes: 145200,
        ),
        StaffDocument(
          id: 'demo_doc_2',
          title: 'Offer Letter',
          documentType: 'Employment',
          fileName: 'offer_letter_emp101.pdf',
          fileSizeBytes: 248000,
        ),
      ],
      leaveRequests: [
        StaffLeaveRequest(
          id: 'demo_lv_1',
          leaveType: 'Paid Leave',
          fromDate: monthDay(8),
          toDate: monthDay(8),
          reason: 'Personal work',
          status: LeaveStatus.approved,
          createdAt: monthDay(2),
        ),
      ],
    );

    state = nextState;
    await _persistSnapshot(nextState);
  }

  Future<void> refreshAll() async {
    final prof = state.profile;
    if (prof == null || state.serverBaseUrl.isEmpty) return;
    if (_isDemoSession) {
      final nextState = state.copyWith(lastSyncedAt: DateTime.now());
      state = nextState;
      await _persistSnapshot(nextState);
      return;
    }
    _hasUserMutated = true;
    state = state.copyWith(isBusy: true);
    try {
      final bundle = await _apiService.refreshPortal(
        baseUrl: state.serverBaseUrl,
        employeeId: prof.employeeId,
        authToken: state.authToken,
        businessName: state.businessName,
        currencySymbol: state.currencySymbol,
      );
      final nextState = _applyBundle(state, bundle);
      state = nextState;
      await _persistSnapshot(nextState);
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  Future<List<double>?> loadEnrolledFaceSignature() async {
    if (_lastCheckInFaceSignature != null) {
      return _lastCheckInFaceSignature;
    }
    final prof = state.profile;
    if (prof == null) return null;
    return _db.loadEnrolledFaceSignature(prof.employeeId);
  }

  Future<void> resetEnrolledFace() async {
    _lastCheckInFaceSignature = null;
    final prof = state.profile;
    if (prof == null) return;
    await _db.deleteEnrolledFaceSignature(prof.employeeId);
  }

  Future<StaffAttendanceEntry> submitSelfPunch({
    required bool isCheckIn,
    String remarks = '',
    FaceVerificationResult? faceResult,
    StaffLocationData? location,
  }) async {
    final prof = state.profile;
    if (prof == null) {
      throw const StaffApiException('Not logged in.');
    }
    final isFaceVerified = faceResult != null && faceResult.verified;
    if (!isCheckIn && !isFaceVerified) {
      throw const StaffApiException(
        'Face verification failed. Check-out requires matching the face used at check-in.',
      );
    }

    _hasUserMutated = true;
    state = state.copyWith(isBusy: true);
    try {
      if (isCheckIn && isFaceVerified && faceResult.signature != null) {
        _lastCheckInFaceSignature = faceResult.signature;
        if (faceResult.isNewEnrollment) {
          await _db.saveEnrolledFaceSignature(
            prof.employeeId,
            faceResult.signature!,
          );
        }
      }

      final now = DateTime.now();
      final entry = _isDemoSession
          ? StaffAttendanceEntry(
              id: 'demo_att_${now.year}_${now.month}_${now.day}',
              date: DateTime(now.year, now.month, now.day),
              status: StaffAttendanceStatus.present,
              checkInTime: isCheckIn ? now : null,
              checkOutTime: isCheckIn ? null : now,
              remarks: remarks,
              deviceName: 'Mobile App (Demo)',
              verifyType:
                  isFaceVerified ? 'Face Recognition' : 'Self Punch',
            )
          : await _apiService.submitPunch(
              baseUrl: state.serverBaseUrl,
              employeeId: prof.employeeId,
              isCheckIn: isCheckIn,
              remarks: remarks,
              authToken: state.authToken,
              faceVerified: isFaceVerified,
              faceMatchScore: faceResult?.matchScore,
              faceImageBase64: faceResult?.imageBase64,
              verifyType:
                  isFaceVerified ? 'Face Recognition' : 'App Punch',
              latitude: location?.latitude,
              longitude: location?.longitude,
              locationName: location?.locationName,
              accuracyMeters: location?.accuracyMeters,
              isWithinGeofence: location?.isWithinGeofence,
            );

      final updated = List<StaffAttendanceEntry>.from(state.attendance);
      final idx = updated.indexWhere((e) =>
          e.date.year == entry.date.year &&
          e.date.month == entry.date.month &&
          e.date.day == entry.date.day);
      late final StaffAttendanceEntry persistedEntry;
      if (idx >= 0) {
        final prev = updated[idx];
        persistedEntry = StaffAttendanceEntry(
          id: entry.id,
          date: entry.date,
          status: entry.status,
          checkInTime: entry.checkInTime ?? prev.checkInTime,
          checkOutTime: entry.checkOutTime ?? prev.checkOutTime,
          overtimeHours: entry.overtimeHours,
          remarks: entry.remarks.isNotEmpty ? entry.remarks : prev.remarks,
          deviceName:
              entry.deviceName.isNotEmpty ? entry.deviceName : prev.deviceName,
          verifyType:
              entry.verifyType.isNotEmpty ? entry.verifyType : prev.verifyType,
        );
        updated[idx] = persistedEntry;
      } else {
        persistedEntry = entry;
        updated.insert(0, persistedEntry);
      }
      final punchTimestamp = isCheckIn
          ? (entry.checkInTime ?? now)
          : (entry.checkOutTime ?? now);
      final newLog = StaffPunchLog(
        isCheckIn: isCheckIn,
        timestamp: punchTimestamp,
        verifyType: entry.verifyType.isNotEmpty
            ? entry.verifyType
            : (isFaceVerified ? 'Face Recognition' : 'App Punch'),
        remarks: remarks.trim(),
        latitude: location?.latitude,
        longitude: location?.longitude,
        locationName: location?.locationName,
        accuracyMeters: location?.accuracyMeters,
        isWithinGeofence: location?.isWithinGeofence,
      );
      state = state.copyWith(
        attendance: updated,
        punchLogs: [...state.todayPunchLogs, newLog],
      );
      await _db.upsertAttendanceEntry(persistedEntry);
      await _db.insertPunchLog(
        employeeId: prof.employeeId,
        log: newLog,
      );
      return entry;
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  Future<StaffLeaveRequest> submitLeaveRequest({
    required String leaveType,
    required DateTime fromDate,
    required DateTime toDate,
    required String reason,
  }) async {
    final prof = state.profile;
    if (prof == null) {
      throw const StaffApiException('Not logged in.');
    }
    _hasUserMutated = true;
    state = state.copyWith(isBusy: true);
    try {
      final created = _isDemoSession
          ? StaffLeaveRequest(
              id: 'demo_lv_${DateTime.now().millisecondsSinceEpoch}',
              leaveType: leaveType,
              fromDate: DateTime(fromDate.year, fromDate.month, fromDate.day),
              toDate: DateTime(toDate.year, toDate.month, toDate.day),
              reason: reason,
              status: LeaveStatus.pending,
              createdAt: DateTime.now(),
            )
          : await _apiService.submitLeaveRequest(
              baseUrl: state.serverBaseUrl,
              employeeId: prof.employeeId,
              leaveType: leaveType,
              fromDate: fromDate,
              toDate: toDate,
              reason: reason,
              authToken: state.authToken,
            );
      state = state.copyWith(
        leaveRequests: [created, ...state.leaveRequests],
      );
      await _db.upsertLeaveRequest(created);
      return created;
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  void logout() {
    _hasUserMutated = true;
    _lastCheckInFaceSignature = null;
    state = state.copyWith(
      clearProfile: true,
      authToken: '',
      attendance: const [],
      salarySlips: const [],
      advances: const [],
      documents: const [],
      leaveRequests: const [],
      punchLogs: const [],
      clearLastSyncedAt: true,
    );
    unawaited(_db.clearSessionData());
  }

  Future<void> _persistSnapshot(StaffAppState target) async {
    final prof = target.profile;
    if (prof == null) return;
    await _db.savePortalSnapshot(
      serverBaseUrl: target.serverBaseUrl,
      authToken: target.authToken,
      businessName: target.businessName,
      currencySymbol: target.currencySymbol,
      themeMode: target.themeMode,
      lastSyncedAt: target.lastSyncedAt,
      profile: prof,
      attendance: target.attendance,
      salarySlips: target.salarySlips,
      advances: target.advances,
      documents: target.documents,
      leaveRequests: target.leaveRequests,
    );
  }

  StaffAppState _applyBundle(StaffAppState current, StaffPortalBundle bundle) {
    return current.copyWith(
      businessName: bundle.businessName,
      currencySymbol: bundle.currencySymbol,
      authToken:
          bundle.authToken.isNotEmpty ? bundle.authToken : current.authToken,
      profile: bundle.profile,
      attendance: bundle.attendance,
      salarySlips: bundle.salarySlips,
      advances: bundle.advances,
      documents: bundle.documents,
      leaveRequests: bundle.leaveRequests,
      lastSyncedAt: DateTime.now(),
    );
  }
}

final staffAppProvider =
    NotifierProvider<StaffAppNotifier, StaffAppState>(StaffAppNotifier.new);
