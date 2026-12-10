import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../models/staff_profile.dart';
import '../services/staff_api_service.dart';

final staffApiServiceProvider = Provider<StaffApiService>((ref) {
  return StaffApiService();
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
      isBusy: isBusy ?? this.isBusy,
      lastSyncedAt:
          clearLastSyncedAt ? null : (lastSyncedAt ?? this.lastSyncedAt),
    );
  }
}

class StaffAppNotifier extends Notifier<StaffAppState> {
  @override
  StaffAppState build() => const StaffAppState();

  StaffApiService get _apiService => ref.read(staffApiServiceProvider);

  void toggleTheme() {
    state = state.copyWith(
      themeMode:
          state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> login({
    required String serverUrl,
    required String employeeId,
    String pin = '',
  }) async {
    state = state.copyWith(isBusy: true);
    try {
      final bundle = await _apiService.loginAndFetchPortal(
        baseUrl: serverUrl,
        identifier: employeeId,
        pin: pin,
      );
      final normalizedUrl = serverUrl.trim().replaceAll(RegExp(r'/+$'), '');
      state = _applyBundle(
        state.copyWith(serverBaseUrl: normalizedUrl),
        bundle,
      );
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  Future<void> refreshAll() async {
    final prof = state.profile;
    if (prof == null || state.serverBaseUrl.isEmpty) return;
    state = state.copyWith(isBusy: true);
    try {
      final bundle = await _apiService.refreshPortal(
        baseUrl: state.serverBaseUrl,
        employeeId: prof.employeeId,
        authToken: state.authToken,
        businessName: state.businessName,
        currencySymbol: state.currencySymbol,
      );
      state = _applyBundle(state, bundle);
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  Future<StaffAttendanceEntry> submitSelfPunch({
    required bool isCheckIn,
    String remarks = '',
  }) async {
    final prof = state.profile;
    if (prof == null) {
      throw const StaffApiException('Not logged in.');
    }
    state = state.copyWith(isBusy: true);
    try {
      final entry = await _apiService.submitPunch(
        baseUrl: state.serverBaseUrl,
        employeeId: prof.employeeId,
        isCheckIn: isCheckIn,
        remarks: remarks,
        authToken: state.authToken,
      );

      final updated = List<StaffAttendanceEntry>.from(state.attendance);
      final idx = updated.indexWhere((e) =>
          e.date.year == entry.date.year &&
          e.date.month == entry.date.month &&
          e.date.day == entry.date.day);
      if (idx >= 0) {
        final prev = updated[idx];
        updated[idx] = StaffAttendanceEntry(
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
      } else {
        updated.insert(0, entry);
      }
      state = state.copyWith(attendance: updated);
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
    state = state.copyWith(isBusy: true);
    try {
      final created = await _apiService.submitLeaveRequest(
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
      return created;
    } finally {
      state = state.copyWith(isBusy: false);
    }
  }

  void logout() {
    state = state.copyWith(
      clearProfile: true,
      authToken: '',
      attendance: const [],
      salarySlips: const [],
      advances: const [],
      documents: const [],
      leaveRequests: const [],
      clearLastSyncedAt: true,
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
