import 'package:drift/drift.dart';

class SessionConfigs extends Table {
  IntColumn get id => integer()();
  TextColumn get serverBaseUrl => text().withDefault(const Constant(''))();
  TextColumn get authToken => text().withDefault(const Constant(''))();
  TextColumn get businessName =>
      text().withDefault(const Constant('StaffKhata'))();
  TextColumn get currencySymbol => text().withDefault(const Constant('₹'))();
  TextColumn get themeMode => text().withDefault(const Constant('light'))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StaffProfileRow')
class StaffProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get employeeId => text()();
  TextColumn get name => text()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get role => text().withDefault(const Constant('Staff'))();
  TextColumn get department => text().withDefault(const Constant('General'))();
  TextColumn get salaryType => text().withDefault(const Constant('Monthly'))();
  RealColumn get baseSalary => real().withDefault(const Constant(0.0))();
  RealColumn get expectedHoursPerDay =>
      real().withDefault(const Constant(8.0))();
  TextColumn get shiftStart => text().withDefault(const Constant('09:00'))();
  TextColumn get shiftEnd => text().withDefault(const Constant('18:00'))();
  BoolColumn get isOvertimePayEnabled =>
      boolean().withDefault(const Constant(true))();
  RealColumn get overtimeRate => real().nullable()();
  DateTimeColumn get joiningDate => dateTime().nullable()();
  DateTimeColumn get dateOfBirth => dateTime().nullable()();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get gender => text().withDefault(const Constant(''))();
  TextColumn get bloodGroup => text().withDefault(const Constant(''))();
  TextColumn get aadhaarNumber => text().withDefault(const Constant(''))();
  TextColumn get panNumber => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get bankDetails => text().withDefault(const Constant(''))();
  TextColumn get emergencyContact => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

class AttendanceEntries extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get status => text()();
  DateTimeColumn get checkInTime => dateTime().nullable()();
  DateTimeColumn get checkOutTime => dateTime().nullable()();
  RealColumn get overtimeHours => real().withDefault(const Constant(0.0))();
  TextColumn get remarks => text().withDefault(const Constant(''))();
  TextColumn get deviceName => text().withDefault(const Constant(''))();
  TextColumn get verifyType => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

class SalarySlips extends Table {
  TextColumn get id => text()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();
  RealColumn get payableDays => real().withDefault(const Constant(0.0))();
  IntColumn get totalDays => integer().withDefault(const Constant(30))();
  RealColumn get overtimeHours => real().withDefault(const Constant(0.0))();
  RealColumn get baseEarnings => real().withDefault(const Constant(0.0))();
  RealColumn get overtimeEarnings => real().withDefault(const Constant(0.0))();
  RealColumn get bonuses => real().withDefault(const Constant(0.0))();
  RealColumn get advanceDeductions => real().withDefault(const Constant(0.0))();
  RealColumn get otherDeductions => real().withDefault(const Constant(0.0))();
  RealColumn get grossSalary => real().withDefault(const Constant(0.0))();
  RealColumn get netPayable => real().withDefault(const Constant(0.0))();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();
  DateTimeColumn get paidAt => dateTime().nullable()();
  TextColumn get paymentMode => text().withDefault(const Constant(''))();
  TextColumn get referenceNumber => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

class AdvanceEntries extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get type => text()();
  RealColumn get amount => real()();
  TextColumn get paymentMode => text().withDefault(const Constant('Cash'))();
  TextColumn get remarks => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StaffDocumentRow')
class StaffDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get documentType => text()();
  TextColumn get fileName => text()();
  TextColumn get fileUrl => text().withDefault(const Constant(''))();
  IntColumn get fileSizeBytes => integer().withDefault(const Constant(0))();
  DateTimeColumn get uploadedAt => dateTime().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

class LeaveRequests extends Table {
  TextColumn get id => text()();
  TextColumn get leaveType => text()();
  DateTimeColumn get fromDate => dateTime()();
  DateTimeColumn get toDate => dateTime()();
  TextColumn get reason => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class EnrolledFaces extends Table {
  TextColumn get employeeId => text()();
  TextColumn get signatureJson => text()();
  DateTimeColumn get enrolledAt => dateTime()();

  @override
  Set<Column> get primaryKey => {employeeId};
}

class PunchLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get employeeId => text()();
  BoolColumn get isCheckIn => boolean()();
  DateTimeColumn get timestamp => dateTime()();
  TextColumn get verifyType => text().withDefault(const Constant(''))();
  TextColumn get remarks => text().withDefault(const Constant(''))();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get locationName => text().nullable()();
  RealColumn get accuracyMeters => real().nullable()();
  BoolColumn get isWithinGeofence => boolean().nullable()();
}
