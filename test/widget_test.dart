import 'dart:convert';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app_by_staff_khata/database/app_database.dart';
import 'package:staff_app_by_staff_khata/main.dart';
import 'package:staff_app_by_staff_khata/providers/staff_app_provider.dart';
import 'package:staff_app_by_staff_khata/services/face_recognition_service.dart';
import 'package:staff_app_by_staff_khata/services/staff_api_service.dart';

class _MismatchOnCheckOutFaceService extends FaceRecognitionService {
  @override
  FaceVerificationResult simulateDemoVerification({
    List<double>? enrolledSignature,
    bool isCheckIn = true,
  }) {
    if (!isCheckIn) {
      return const FaceVerificationResult(
        verified: false,
        matchScore: 0.71,
        message:
            'Face mismatch! Check-out face does not match the face used at check-in (71% match). Check-out is not allowed.',
      );
    }
    return super.simulateDemoVerification(
      enrolledSignature: enrolledSignature,
      isCheckIn: isCheckIn,
    );
  }
}

void main() {
  testWidgets(
      'Employee logs in via API, punches, applies leave, inspects calendar/pay/profile on 320px viewport',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime.now();
    final day5 = DateTime(now.year, now.month, 5);
    var punchCalled = false;
    var leaveCalled = false;

    final api = StaffApiService(
      httpTransport: (method, uri, headers, body) async {
        if (method == 'POST' && uri.path == '/api/staff/login') {
          return (
            statusCode: 200,
            body: jsonEncode({
              'businessName': 'Apex Store',
              'currencySymbol': '₹',
              'token': 'tok_123',
              'profile': {
                'id': 'emp_10',
                'employeeId': 'EMP-010',
                'name': 'Sneka',
                'role': 'Supervisor',
                'department': 'Operations',
                'salaryType': 'Monthly',
                'baseSalary': 22000,
                'expectedHoursPerDay': 8.0,
                'isOvertimePayEnabled': true,
                'overtimeRate': 150,
                'phone': '9876543210',
              },
              'attendance': [
                {
                  'id': 'att_5',
                  'date': day5.toIso8601String(),
                  'status': 'present',
                  'checkInTime':
                      DateTime(now.year, now.month, 5, 9, 0).toIso8601String(),
                  'checkOutTime': DateTime(now.year, now.month, 5, 18, 30)
                      .toIso8601String(),
                  'overtimeHours': 1.5,
                  'remarks': 'Stock count',
                },
              ],
              'salarySlips': [
                {
                  'id': 'slip_prev',
                  'month': 11,
                  'year': 2026,
                  'payableDays': 28,
                  'totalDays': 30,
                  'overtimeHours': 3,
                  'baseEarnings': 22000,
                  'overtimeEarnings': 450,
                  'advanceDeductions': 1000,
                  'grossSalary': 22450,
                  'netPayable': 21450,
                  'isPaid': true,
                  'paymentMode': 'UPI',
                },
              ],
              'advances': [
                {
                  'id': 'adv_1',
                  'date': '2026-11-12',
                  'type': 'given',
                  'amount': 2500,
                  'paymentMode': 'Cash',
                  'remarks': 'Personal loan',
                },
              ],
              'documents': [
                {
                  'id': 'doc_1',
                  'title': 'Aadhaar Copy',
                  'documentType': 'Identity',
                  'fileName': 'aadhaar.pdf',
                  'fileSizeBytes': 102400,
                },
              ],
              'leaves': [],
            }),
          );
        }
        if (method == 'POST' && uri.path == '/api/staff/punch') {
          punchCalled = true;
          return (
            statusCode: 200,
            body: jsonEncode({
              'attendance': {
                'id': 'att_today',
                'date': now.toIso8601String(),
                'status': 'present',
                'checkInTime': now.toIso8601String(),
                'remarks': 'Arrived on time',
              },
            }),
          );
        }
        if (method == 'POST' && uri.path == '/api/staff/leaves') {
          leaveCalled = true;
          return (
            statusCode: 201,
            body: jsonEncode({
              'leave': {
                'id': 'lv_1',
                'leaveType': 'Paid Leave',
                'fromDate': now.toIso8601String(),
                'toDate': now.toIso8601String(),
                'reason': 'Doctor visit',
                'status': 'pending',
              },
            }),
          );
        }
        return (statusCode: 200, body: '{}');
      },
    );

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          staffApiServiceProvider.overrideWithValue(api),
          appDatabaseProvider.overrideWithValue(db),
        ],
        child: const StaffCompanionApp(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Login via API URL + Employee ID
    expect(find.text('StaffKhata Employee Portal'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'StaffKhata Server URL'),
      'https://hr.example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Employee ID / Phone'),
      'EMP-010',
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    // 2. Home Dashboard + Self Check-In (Face Recognition) + Leave Request
    expect(find.text('Hello, Sneka'), findsOneWidget);
    await tester.tap(find.text('Check In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate Face Scan (Demo)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Check In Now'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Arrived on time');
    await tester.tap(find.text('Check In Now'));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    expect(punchCalled, isTrue);

    await tester.drag(find.byType(ListView).first, const Offset(0, -350));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Apply Leave'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply Leave'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Doctor visit');
    await tester.tap(find.text('Submit Request'));
    await tester.pumpAndSettle();
    expect(leaveCalled, isTrue);
    expect(find.textContaining('Doctor visit'), findsOneWidget);

    // 3. Attendance Calendar & Day Summary Popup
    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();

    expect(find.text('9.5h'), findsOneWidget);
    final day5Cell =
        find.descendant(of: find.byType(GridView), matching: find.text('5'));
    await tester.ensureVisible(day5Cell);
    await tester.pumpAndSettle();
    await tester.tap(day5Cell);
    await tester.pumpAndSettle();

    expect(find.text('Attendance Summary'), findsOneWidget);
    expect(find.text('09:00'), findsOneWidget);
    expect(find.text('18:30'), findsOneWidget);
    expect(find.text('9h 30m (9.5h)'), findsOneWidget);
    expect(find.text('Stock count'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    // 4. Pay & Khata
    await tester.tap(find.text('Pay & Khata'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('November 2026'));
    await tester.pumpAndSettle();
    expect(find.text('November 2026 Payslip'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Advance Khata (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Outstanding Advance'), findsOneWidget);
    expect(find.text('₹2500'), findsOneWidget);

    // 5. Profile, ID Card, Documents & Sign Out
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('STAFF IDENTITY CARD'), findsOneWidget);
    expect(find.text('ID: EMP-010'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -350));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Aadhaar Copy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aadhaar Copy'));
    await tester.pumpAndSettle();
    expect(find.text('aadhaar.pdf'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text('StaffKhata Employee Portal'), findsOneWidget);
  });

  testWidgets('Demo login button populates dummy data and supports check-in',
      (WidgetTester tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
        ],
        child: const StaffCompanionApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue with Demo Data'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Rahul Sharma'), findsOneWidget);
    await tester.tap(find.text('Check In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate Face Scan (Demo)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Check In Now'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check In Now'));
    await tester.pumpAndSettle();
    expect(find.text('Checked in successfully!'), findsOneWidget);
    final checkInBtn = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Check In'),
    );
    expect(checkInBtn.onPressed, isNull);

    // Check out with matching face -> Check Out becomes disabled, Check In re-enabled
    await tester.tap(find.text('Check Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate Face Scan (Demo)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Check Out Now'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check Out Now'));
    await tester.pumpAndSettle();
    expect(find.text('Checked out successfully!'), findsOneWidget);

    final checkInBtnAfterOut = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Check In'),
    );
    final checkOutBtnAfterOut = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'Check Out'),
    );
    expect(checkInBtnAfterOut.onPressed, isNotNull);
    expect(checkOutBtnAfterOut.onPressed, isNull);
    expect(find.textContaining('Total Working Hours:'), findsOneWidget);
    expect(find.text("Today's Punch Logs"), findsOneWidget);
  });

  testWidgets('Check-out is blocked when face does not match check-in face',
      (WidgetTester tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final fakeFaceService = _MismatchOnCheckOutFaceService();
    addTearDown(fakeFaceService.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          faceRecognitionServiceProvider.overrideWithValue(fakeFaceService),
        ],
        child: const StaffCompanionApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue with Demo Data'));
    await tester.pumpAndSettle();

    // Check in with person X face
    await tester.tap(find.text('Check In'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate Face Scan (Demo)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Check In Now'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check In Now'));
    await tester.pumpAndSettle();
    expect(find.text('Checked in successfully!'), findsOneWidget);

    // Attempt check-out with a different face
    await tester.tap(find.text('Check Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate Face Scan (Demo)'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Face mismatch! Check-out face does not match'),
      findsWidgets,
    );
    final checkOutBtn = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Check Out Now'),
    );
    expect(checkOutBtn.onPressed, isNull);
  });
}
