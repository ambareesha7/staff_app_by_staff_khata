import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app_by_staff_khata/models/attendance_entry.dart';
import 'package:staff_app_by_staff_khata/models/salary_slip_model.dart';
import 'package:staff_app_by_staff_khata/services/staff_api_service.dart';

void main() {
  group('StaffApiService Tests', () {
    test('parseAndValidateBaseUrl validates http/https URLs cleanly', () {
      expect(
        StaffApiService.parseAndValidateBaseUrl('https://hr.example.com/').toString(),
        'https://hr.example.com',
      );
      expect(
        StaffApiService.parseAndValidateBaseUrl('http://192.168.1.10:8080').toString(),
        'http://192.168.1.10:8080',
      );
      expect(
        () => StaffApiService.parseAndValidateBaseUrl(''),
        throwsA(isA<StaffApiException>()),
      );
      expect(
        () => StaffApiService.parseAndValidateBaseUrl('ftp://hr.example.com'),
        throwsA(isA<StaffApiException>()),
      );
    });

    test('loginAndFetchPortal fetches split endpoints and groups raw punches',
        () async {
      final api = StaffApiService(
        httpTransport: (method, uri, headers, body) async {
          if (method == 'POST' && uri.path == '/api/staff/login') {
            return (
              statusCode: 200,
              body: jsonEncode({
                'businessName': 'Apex Textiles',
                'currencySymbol': '₹',
                'token': 'jwt_abc',
                'profile': {
                  'id': 'emp_1',
                  'employeeId': 'EMP-045',
                  'name': 'Sneka',
                  'role': 'QC Lead',
                  'department': 'Quality',
                  'salaryType': 'Monthly',
                  'baseSalary': 24000,
                  'expectedHoursPerDay': 8.0,
                  'isOvertimePayEnabled': true,
                  'overtimeRate': 180,
                },
              }),
            );
          }
          if (uri.path == '/api/staff/attendance') {
            return (
              statusCode: 200,
              body: jsonEncode([
                {
                  'timestamp': '2026-12-03T09:00:00',
                  'punch_type': 'Check-In',
                  'verify_type': 'Face Recognition',
                  'device_name': 'Main eSSL Scanner',
                },
                {
                  'timestamp': '2026-12-03T19:00:00',
                  'punch_type': 'Check-Out',
                  'verify_type': 'Face Recognition',
                  'device_name': 'Main eSSL Scanner',
                },
              ]),
            );
          }
          if (uri.path == '/api/staff/salary-slips') {
            return (
              statusCode: 200,
              body: jsonEncode([
                {
                  'id': 'slip_11',
                  'month': 11,
                  'year': 2026,
                  'payableDays': 26,
                  'totalDays': 30,
                  'overtimeHours': 4,
                  'baseEarnings': 24000,
                  'overtimeEarnings': 720,
                  'advanceDeductions': 1000,
                  'grossSalary': 24720,
                  'netPayable': 23720,
                  'isPaid': true,
                  'paymentMode': 'UPI',
                },
              ]),
            );
          }
          if (uri.path == '/api/staff/advances') {
            return (
              statusCode: 200,
              body: jsonEncode([
                {
                  'id': 'adv_1',
                  'date': '2026-11-10',
                  'type': 'given',
                  'amount': 3000,
                  'paymentMode': 'UPI',
                  'remarks': 'Festival advance',
                },
                {
                  'id': 'adv_2',
                  'date': '2026-11-30',
                  'type': 'repaid',
                  'amount': 1000,
                  'paymentMode': 'Payroll',
                },
              ]),
            );
          }
          if (uri.path == '/api/staff/documents') {
            return (
              statusCode: 200,
              body: jsonEncode([
                {
                  'id': 'doc_1',
                  'title': 'Appointment Letter',
                  'documentType': 'Contract',
                  'fileName': 'appointment.pdf',
                  'fileSizeBytes': 124000,
                },
              ]),
            );
          }
          if (uri.path == '/api/staff/leaves') {
            return (
              statusCode: 200,
              body: jsonEncode([
                {
                  'id': 'lv_1',
                  'leaveType': 'Paid Leave',
                  'fromDate': '2026-12-15',
                  'toDate': '2026-12-16',
                  'reason': 'Family event',
                  'status': 'approved',
                },
              ]),
            );
          }
          return (statusCode: 404, body: '{}');
        },
      );

      final bundle = await api.loginAndFetchPortal(
        baseUrl: 'https://hr.example.com',
        identifier: 'EMP-045',
        pin: '1234',
      );

      expect(bundle.businessName, 'Apex Textiles');
      expect(bundle.profile.name, 'Sneka');
      expect(bundle.attendance.length, 1);
      expect(bundle.attendance.first.status, StaffAttendanceStatus.present);
      expect(bundle.attendance.first.calculatedWorkHours, 10.0);
      expect(bundle.attendance.first.overtimeHours, 2.0);
      expect(bundle.salarySlips.first.netPayable, 23720);
      expect(bundle.advances.length, 2);
      expect(bundle.documents.first.title, 'Appointment Letter');
      expect(bundle.leaveRequests.first.status, LeaveStatus.approved);
    });

    test('submitPunch and submitLeaveRequest call expected endpoints', () async {
      String? lastMethod;
      Uri? lastUri;
      Map<String, dynamic>? lastBody;

      final api = StaffApiService(
        httpTransport: (method, uri, headers, body) async {
          lastMethod = method;
          lastUri = uri;
          lastBody = body != null ? jsonDecode(body) as Map<String, dynamic> : null;
          if (uri.path == '/api/staff/punch') {
            return (
              statusCode: 200,
              body: jsonEncode({
                'attendance': {
                  'id': 'att_today',
                  'date': '2026-12-10',
                  'status': 'present',
                  'checkInTime': '2026-12-10T09:00:00',
                  'remarks': 'Morning start',
                },
              }),
            );
          }
          return (
            statusCode: 201,
            body: jsonEncode({
              'leave': {
                'id': 'lv_new',
                'leaveType': 'Sick Leave',
                'fromDate': '2026-12-12',
                'toDate': '2026-12-12',
                'reason': 'Fever',
                'status': 'pending',
              },
            }),
          );
        },
      );

      final punch = await api.submitPunch(
        baseUrl: 'https://hr.example.com',
        employeeId: 'EMP-045',
        isCheckIn: true,
        remarks: 'Morning start',
        authToken: 'tok',
      );
      expect(lastMethod, 'POST');
      expect(lastUri!.path, '/api/staff/punch');
      expect(lastBody!['punchType'], 'Check-In');
      expect(punch.remarks, 'Morning start');

      final leave = await api.submitLeaveRequest(
        baseUrl: 'https://hr.example.com',
        employeeId: 'EMP-045',
        leaveType: 'Sick Leave',
        fromDate: DateTime(2026, 12, 12),
        toDate: DateTime(2026, 12, 12),
        reason: 'Fever',
        authToken: 'tok',
      );
      expect(lastUri!.path, '/api/staff/leaves');
      expect(leave.leaveType, 'Sick Leave');
      expect(leave.status, LeaveStatus.pending);
    });

    test('login throws StaffApiException on HTTP 401', () async {
      final api = StaffApiService(
        httpTransport: (_, _, _, _) async => (
          statusCode: 401,
          body: '{"message":"Invalid credentials"}',
        ),
      );

      await expectLater(
        api.loginAndFetchPortal(
          baseUrl: 'https://hr.example.com',
          identifier: 'EMP-045',
          pin: 'bad',
        ),
        throwsA(isA<StaffApiException>()),
      );
    });
  });
}
