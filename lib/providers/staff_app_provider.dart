import 'package:material_ui/material_ui.dart';
import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../models/staff_profile.dart';
import '../services/staff_api_service.dart';

class StaffAppProvider extends ChangeNotifier {
  final StaffApiService _apiService;

  String _serverBaseUrl = '';
  String _authToken = '';
  String _businessName = 'StaffKhata';
  String _currencySymbol = '₹';
  ThemeMode _themeMode = ThemeMode.light;

  StaffProfile? _profile;
  List<StaffAttendanceEntry> _attendance = const [];
  List<StaffSalarySlip> _salarySlips = const [];
  List<StaffAdvanceEntry> _advances = const [];
  List<StaffDocument> _documents = const [];
  List<StaffLeaveRequest> _leaveRequests = const [];

  bool _isBusy = false;
  DateTime? _lastSyncedAt;

  StaffAppProvider({StaffApiService? apiService})
      : _apiService = apiService ?? StaffApiService();

  bool get isAuthenticated => _profile != null;
  bool get isBusy => _isBusy;
  String get serverBaseUrl => _serverBaseUrl;
  String get authToken => _authToken;
  String get businessName => _businessName;
  String get currencySymbol => _currencySymbol;
  ThemeMode get themeMode => _themeMode;
  DateTime? get lastSyncedAt => _lastSyncedAt;

  StaffProfile? get profile => _profile;
  List<StaffAttendanceEntry> get attendance => _attendance;
  List<StaffSalarySlip> get salarySlips => _salarySlips;
  List<StaffAdvanceEntry> get advances => _advances;
  List<StaffDocument> get documents => _documents;
  List<StaffLeaveRequest> get leaveRequests => _leaveRequests;

  double get outstandingAdvanceBalance {
    var balance = 0.0;
    for (final a in _advances) {
      if (a.type == StaffAdvanceType.given) {
        balance += a.amount;
      } else {
        balance -= a.amount;
      }
    }
    return balance;
  }

  int get pendingLeavesCount =>
      _leaveRequests.where((l) => l.status == LeaveStatus.pending).length;

  List<StaffAttendanceEntry> getAttendanceForMonth(int year, int month) {
    return _attendance
        .where((e) => e.date.year == year && e.date.month == month)
        .toList();
  }

  StaffAttendanceEntry? get todayAttendance {
    final now = DateTime.now();
    for (final e in _attendance) {
      if (e.date.year == now.year &&
          e.date.month == now.month &&
          e.date.day == now.day) {
        return e;
      }
    }
    return null;
  }

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> login({
    required String serverUrl,
    required String employeeId,
    String pin = '',
  }) async {
    _isBusy = true;
    notifyListeners();
    try {
      final bundle = await _apiService.loginAndFetchPortal(
        baseUrl: serverUrl,
        identifier: employeeId,
        pin: pin,
      );
      _serverBaseUrl = serverUrl.trim().replaceAll(RegExp(r'/+$'), '');
      _applyBundle(bundle);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> refreshAll() async {
    final prof = _profile;
    if (prof == null || _serverBaseUrl.isEmpty) return;
    _isBusy = true;
    notifyListeners();
    try {
      final bundle = await _apiService.refreshPortal(
        baseUrl: _serverBaseUrl,
        employeeId: prof.employeeId,
        authToken: _authToken,
        businessName: _businessName,
        currencySymbol: _currencySymbol,
      );
      _applyBundle(bundle);
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<StaffAttendanceEntry> submitSelfPunch({
    required bool isCheckIn,
    String remarks = '',
  }) async {
    final prof = _profile;
    if (prof == null) {
      throw const StaffApiException('Not logged in.');
    }
    _isBusy = true;
    notifyListeners();
    try {
      final entry = await _apiService.submitPunch(
        baseUrl: _serverBaseUrl,
        employeeId: prof.employeeId,
        isCheckIn: isCheckIn,
        remarks: remarks,
        authToken: _authToken,
      );

      final updated = List<StaffAttendanceEntry>.from(_attendance);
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
      _attendance = updated;
      return entry;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<StaffLeaveRequest> submitLeaveRequest({
    required String leaveType,
    required DateTime fromDate,
    required DateTime toDate,
    required String reason,
  }) async {
    final prof = _profile;
    if (prof == null) {
      throw const StaffApiException('Not logged in.');
    }
    _isBusy = true;
    notifyListeners();
    try {
      final created = await _apiService.submitLeaveRequest(
        baseUrl: _serverBaseUrl,
        employeeId: prof.employeeId,
        leaveType: leaveType,
        fromDate: fromDate,
        toDate: toDate,
        reason: reason,
        authToken: _authToken,
      );
      _leaveRequests = [created, ..._leaveRequests];
      return created;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  void logout() {
    _profile = null;
    _authToken = '';
    _attendance = const [];
    _salarySlips = const [];
    _advances = const [];
    _documents = const [];
    _leaveRequests = const [];
    _lastSyncedAt = null;
    notifyListeners();
  }

  void _applyBundle(StaffPortalBundle bundle) {
    _businessName = bundle.businessName;
    _currencySymbol = bundle.currencySymbol;
    if (bundle.authToken.isNotEmpty) {
      _authToken = bundle.authToken;
    }
    _profile = bundle.profile;
    _attendance = bundle.attendance;
    _salarySlips = bundle.salarySlips;
    _advances = bundle.advances;
    _documents = bundle.documents;
    _leaveRequests = bundle.leaveRequests;
    _lastSyncedAt = DateTime.now();
  }
}

class StaffAppScope extends InheritedNotifier<StaffAppProvider> {
  const StaffAppScope({
    super.key,
    required StaffAppProvider notifier,
    required super.child,
  }) : super(notifier: notifier);

  static StaffAppProvider of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StaffAppScope>();
    assert(scope != null, 'No StaffAppScope found in context');
    return scope!.notifier!;
  }
}

extension StaffAppContextX on BuildContext {
  StaffAppProvider get staffApp => StaffAppScope.of(this);
}
