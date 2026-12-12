import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../models/attendance_entry.dart';
import '../models/salary_slip_model.dart';
import '../models/staff_profile.dart';

typedef ApiHttpTransport = Future<({int statusCode, String body})> Function(
  String method,
  Uri uri,
  Map<String, String> headers,
  String? body,
);

class StaffApiException implements Exception {
  final String message;
  final int? statusCode;

  const StaffApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class StaffPortalBundle {
  final String businessName;
  final String currencySymbol;
  final String authToken;
  final StaffProfile profile;
  final List<StaffAttendanceEntry> attendance;
  final List<StaffSalarySlip> salarySlips;
  final List<StaffAdvanceEntry> advances;
  final List<StaffDocument> documents;
  final List<StaffLeaveRequest> leaveRequests;

  const StaffPortalBundle({
    this.businessName = 'StaffKhata',
    this.currencySymbol = '₹',
    this.authToken = '',
    required this.profile,
    this.attendance = const [],
    this.salarySlips = const [],
    this.advances = const [],
    this.documents = const [],
    this.leaveRequests = const [],
  });
}

class StaffApiService {
  final ApiHttpTransport _http;
  final Duration timeout;

  StaffApiService({
    ApiHttpTransport? httpTransport,
    this.timeout = const Duration(seconds: 15),
  }) : _http = httpTransport ?? _defaultHttpTransport;

  static Future<({int statusCode, String body})> _defaultHttpTransport(
    String method,
    Uri uri,
    Map<String, String> headers,
    String? body,
  ) async {
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 15);
    try {
      final request = await client.openUrl(method, uri).timeout(
            const Duration(seconds: 15),
          );
      headers.forEach((k, v) => request.headers.set(k, v));
      if (body != null && body.isNotEmpty) {
        request.headers.contentType = ContentType.json;
        request.write(body);
      }
      final response = await request.close().timeout(
            const Duration(seconds: 15),
          );
      final respBody = await response.transform(utf8.decoder).join().timeout(
            const Duration(seconds: 15),
          );
      return (statusCode: response.statusCode, body: respBody);
    } on SocketException catch (e) {
      throw StaffApiException(
        'Cannot reach server ${uri.host}: ${e.message}',
      );
    } on TimeoutException {
      throw StaffApiException(
        'Request to ${uri.host} timed out.',
      );
    } on HandshakeException catch (e) {
      throw StaffApiException('SSL error connecting to ${uri.host}: ${e.message}');
    } finally {
      client.close(force: true);
    }
  }

  /// Validates that [rawUrl] is a valid `http://` or `https://` base URL.
  static Uri parseAndValidateBaseUrl(String rawUrl) {
    final trimmed = rawUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (trimmed.isEmpty) {
      throw const StaffApiException('Server URL is required.');
    }
    final uri = Uri.tryParse(trimmed);
    if (uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.trim().isEmpty) {
      throw const StaffApiException(
        'Enter a valid HTTP/HTTPS server URL (e.g. https://hr.example.com).',
      );
    }
    return uri;
  }

  Uri _endpoint(String baseUrl, String path, [Map<String, String>? query]) {
    final base = parseAndValidateBaseUrl(baseUrl);
    final normalizedPath =
        base.path.isEmpty ? path : '${base.path.replaceAll(RegExp(r'/+$'), '')}$path';
    return base.replace(
      path: normalizedPath,
      queryParameters: (query != null && query.isNotEmpty) ? query : null,
    );
  }

  Map<String, String> _headers(String? authToken) => {
        HttpHeaders.acceptHeader: 'application/json',
        if (authToken != null && authToken.isNotEmpty)
          HttpHeaders.authorizationHeader: 'Bearer $authToken',
      };

  Future<StaffPortalBundle> loginAndFetchPortal({
    required String baseUrl,
    required String identifier,
    String pin = '',
  }) async {
    final cleanId = identifier.trim();
    if (cleanId.isEmpty) {
      throw const StaffApiException('Employee ID or Phone number is required.');
    }

    final loginUri = _endpoint(baseUrl, '/api/staff/login');
    final resp = await _http(
      'POST',
      loginUri,
      _headers(null),
      jsonEncode({
        'employeeId': cleanId,
        'identifier': cleanId,
        'pin': pin.trim(),
      }),
    );

    if (resp.statusCode == 401 || resp.statusCode == 403) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ?? 'Invalid Employee ID or PIN.',
        statusCode: resp.statusCode,
      );
    }
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ??
            'Server returned HTTP ${resp.statusCode} on login.',
        statusCode: resp.statusCode,
      );
    }

    final map = _decodeJsonMap(resp.body);
    final rawProfile = _extractProfileMap(map);
    if (rawProfile == null) {
      throw const StaffApiException('Server response is missing employee profile.');
    }

    final profile = StaffProfile.fromJson(rawProfile);
    final token = (map['token'] ?? map['authToken'] ?? '').toString();
    final businessName = (map['businessName'] ?? 'StaffKhata').toString();
    final currencySymbol = (map['currencySymbol'] ?? '₹').toString();

    return _hydrateBundle(
      baseUrl: baseUrl,
      authToken: token,
      businessName: businessName,
      currencySymbol: currencySymbol,
      profile: profile,
      initialPayload: map,
    );
  }

  Future<StaffPortalBundle> refreshPortal({
    required String baseUrl,
    required String employeeId,
    String? authToken,
    String businessName = 'StaffKhata',
    String currencySymbol = '₹',
  }) async {
    final profileUri = _endpoint(
      baseUrl,
      '/api/staff/profile',
      {'employeeId': employeeId},
    );
    final resp = await _http('GET', profileUri, _headers(authToken), null);
    if (resp.statusCode == 401 || resp.statusCode == 403) {
      throw StaffApiException(
        'Session expired. Please log in again.',
        statusCode: resp.statusCode,
      );
    }
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ??
            'Failed to refresh staff profile (HTTP ${resp.statusCode}).',
        statusCode: resp.statusCode,
      );
    }

    final map = _decodeJsonMap(resp.body);
    final rawProfile = _extractProfileMap(map) ?? map;
    final profile = StaffProfile.fromJson(rawProfile);

    return _hydrateBundle(
      baseUrl: baseUrl,
      authToken: authToken ?? '',
      businessName: (map['businessName'] ?? businessName).toString(),
      currencySymbol: (map['currencySymbol'] ?? currencySymbol).toString(),
      profile: profile,
      initialPayload: map,
    );
  }

  Future<StaffAttendanceEntry> submitPunch({
    required String baseUrl,
    required String employeeId,
    required bool isCheckIn,
    DateTime? timestamp,
    String remarks = '',
    String? authToken,
    bool faceVerified = false,
    double? faceMatchScore,
    String? faceImageBase64,
    String verifyType = 'App Punch',
    double? latitude,
    double? longitude,
    String? locationName,
    double? accuracyMeters,
    bool? isWithinGeofence,
  }) async {
    final ts = timestamp ?? DateTime.now();
    final uri = _endpoint(baseUrl, '/api/staff/punch');
    final resp = await _http(
      'POST',
      uri,
      _headers(authToken),
      jsonEncode({
        'employeeId': employeeId,
        'punchType': isCheckIn ? 'Check-In' : 'Check-Out',
        'timestamp': ts.toIso8601String(),
        'remarks': remarks.trim(),
        'verifyType': verifyType,
        'faceVerified': faceVerified,
        'faceMatchScore': ?faceMatchScore,
        if (faceImageBase64 != null && faceImageBase64.isNotEmpty)
          'faceImageBase64': faceImageBase64,
        'latitude': ?latitude,
        'longitude': ?longitude,
        'locationName': ?locationName,
        'accuracyMeters': ?accuracyMeters,
        'isWithinGeofence': ?isWithinGeofence,
      }),
    );

    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ??
            'Failed to submit punch (HTTP ${resp.statusCode}).',
        statusCode: resp.statusCode,
      );
    }

    final map = _decodeJsonMap(resp.body);
    final recordRaw = map['attendance'] ?? map['record'] ?? map['data'] ?? map;
    if (recordRaw is Map) {
      return StaffAttendanceEntry.fromJson(Map<String, dynamic>.from(recordRaw));
    }
    return StaffAttendanceEntry(
      id: ts.toIso8601String(),
      date: DateTime(ts.year, ts.month, ts.day),
      status: StaffAttendanceStatus.present,
      checkInTime: isCheckIn ? ts : null,
      checkOutTime: isCheckIn ? null : ts,
      remarks: remarks.trim(),
      deviceName: 'Mobile Self-Punch',
      verifyType: 'App Punch',
    );
  }

  Future<StaffLeaveRequest> submitLeaveRequest({
    required String baseUrl,
    required String employeeId,
    required String leaveType,
    required DateTime fromDate,
    required DateTime toDate,
    required String reason,
    String? authToken,
  }) async {
    if (reason.trim().isEmpty) {
      throw const StaffApiException('Please provide a reason for your leave.');
    }
    if (toDate.isBefore(fromDate)) {
      throw const StaffApiException('To date cannot be before From date.');
    }

    final uri = _endpoint(baseUrl, '/api/staff/leaves');
    final resp = await _http(
      'POST',
      uri,
      _headers(authToken),
      jsonEncode({
        'employeeId': employeeId,
        'leaveType': leaveType,
        'fromDate': _isoDate(fromDate),
        'toDate': _isoDate(toDate),
        'reason': reason.trim(),
      }),
    );

    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ??
            'Failed to submit leave request (HTTP ${resp.statusCode}).',
        statusCode: resp.statusCode,
      );
    }

    final map = _decodeJsonMap(resp.body);
    final leaveRaw = map['leave'] ?? map['data'] ?? map;
    if (leaveRaw is Map) {
      return StaffLeaveRequest.fromJson(Map<String, dynamic>.from(leaveRaw));
    }
    return StaffLeaveRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      leaveType: leaveType,
      fromDate: DateTime(fromDate.year, fromDate.month, fromDate.day),
      toDate: DateTime(toDate.year, toDate.month, toDate.day),
      reason: reason.trim(),
      status: LeaveStatus.pending,
      createdAt: DateTime.now(),
    );
  }

  Future<StaffPortalBundle> _hydrateBundle({
    required String baseUrl,
    required String authToken,
    required String businessName,
    required String currencySymbol,
    required StaffProfile profile,
    required Map<String, dynamic> initialPayload,
  }) async {
    final empQuery = {'employeeId': profile.employeeId};

    final rawAtt = initialPayload['attendance'] ??
        await _fetchOptionalList(
          baseUrl,
          '/api/staff/attendance',
          empQuery,
          authToken,
        );
    final rawSlips = initialPayload['salarySlips'] ??
        initialPayload['slips'] ??
        await _fetchOptionalList(
          baseUrl,
          '/api/staff/salary-slips',
          empQuery,
          authToken,
        );
    final rawAdvances = initialPayload['advances'] ??
        await _fetchOptionalList(
          baseUrl,
          '/api/staff/advances',
          empQuery,
          authToken,
        );
    final rawDocs = initialPayload['documents'] ??
        await _fetchOptionalList(
          baseUrl,
          '/api/staff/documents',
          empQuery,
          authToken,
        );
    final rawLeaves = initialPayload['leaves'] ??
        initialPayload['leaveRequests'] ??
        await _fetchOptionalList(
          baseUrl,
          '/api/staff/leaves',
          empQuery,
          authToken,
        );

    return StaffPortalBundle(
      businessName: businessName,
      currencySymbol: currencySymbol,
      authToken: authToken,
      profile: profile,
      attendance: _parseAttendanceList(rawAtt, profile),
      salarySlips: _parseList(rawSlips, StaffSalarySlip.fromJson)
        ..sort((a, b) => (b.year * 12 + b.month).compareTo(a.year * 12 + a.month)),
      advances: _parseList(rawAdvances, StaffAdvanceEntry.fromJson)
        ..sort((a, b) => b.date.compareTo(a.date)),
      documents: _parseList(rawDocs, StaffDocument.fromJson),
      leaveRequests: _parseList(rawLeaves, StaffLeaveRequest.fromJson)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
    );
  }

  Future<List<dynamic>> _fetchOptionalList(
    String baseUrl,
    String path,
    Map<String, String> query,
    String authToken,
  ) async {
    final uri = _endpoint(baseUrl, path, query);
    final resp = await _http('GET', uri, _headers(authToken), null);
    if (resp.statusCode == 404) return const [];
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw StaffApiException(
        _extractErrorMessage(resp.body) ??
            'Failed loading $path (HTTP ${resp.statusCode}).',
        statusCode: resp.statusCode,
      );
    }
    final decoded = jsonDecode(resp.body);
    if (decoded is List) return decoded;
    if (decoded is Map) {
      final list = decoded['data'] ??
          decoded['items'] ??
          decoded['attendance'] ??
          decoded['slips'] ??
          decoded['advances'] ??
          decoded['documents'] ??
          decoded['leaves'];
      if (list is List) return list;
    }
    return const [];
  }

  List<StaffAttendanceEntry> _parseAttendanceList(
    dynamic raw,
    StaffProfile profile,
  ) {
    if (raw is! List) return const [];
    final entries = <StaffAttendanceEntry>[];
    final punchBuckets = <String, List<Map<String, dynamic>>>{};

    for (final item in raw) {
      if (item is! Map) continue;
      final map = Map<String, dynamic>.from(item);
      if (map.containsKey('timestamp') &&
          !map.containsKey('checkInTime') &&
          !map.containsKey('status')) {
        final ts = DateTime.tryParse(map['timestamp'].toString());
        if (ts == null) continue;
        final key = '${ts.year}-${ts.month}-${ts.day}';
        punchBuckets.putIfAbsent(key, () => []).add(map);
      } else {
        entries.add(StaffAttendanceEntry.fromJson(map));
      }
    }

    for (final bucket in punchBuckets.entries) {
      bucket.value.sort((a, b) => DateTime.parse(a['timestamp'].toString())
          .compareTo(DateTime.parse(b['timestamp'].toString())));
      final first = DateTime.parse(bucket.value.first['timestamp'].toString());
      final last = DateTime.parse(bucket.value.last['timestamp'].toString());
      final checkOut =
          last.difference(first).inSeconds > 2 ? last : null;
      var ot = 0.0;
      if (checkOut != null && profile.isOvertimePayEnabled) {
        final worked = checkOut.difference(first).inMinutes / 60.0;
        if (worked > profile.expectedHoursPerDay) {
          ot = double.parse(
            (worked - profile.expectedHoursPerDay).toStringAsFixed(2),
          );
        }
      }
      entries.add(StaffAttendanceEntry(
        id: bucket.key,
        date: DateTime(first.year, first.month, first.day),
        status: StaffAttendanceStatus.present,
        checkInTime: first,
        checkOutTime: checkOut,
        overtimeHours: ot,
        deviceName: (bucket.value.first['device_name'] ?? '').toString(),
        verifyType: (bucket.value.first['verify_type'] ?? '').toString(),
      ));
    }

    entries.sort((a, b) => b.date.compareTo(a.date));
    return entries;
  }

  List<T> _parseList<T>(
    dynamic raw,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (raw is! List) return <T>[];
    return raw
        .whereType<Map>()
        .map((m) => fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Map<String, dynamic> _decodeJsonMap(String body) {
    if (body.trim().isEmpty) return <String, dynamic>{};
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      throw const StaffApiException('Expected JSON object from server.');
    } on FormatException {
      throw const StaffApiException('Invalid JSON returned by server.');
    }
  }

  Map<String, dynamic>? _extractProfileMap(Map<String, dynamic> map) {
    final nested = map['profile'] ?? map['employee'] ?? map['user'] ?? map['staff'];
    if (nested is Map) return Map<String, dynamic>.from(nested);
    if (map.containsKey('employeeId') || map.containsKey('user_id')) {
      return map;
    }
    return null;
  }

  String? _extractErrorMessage(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        final msg = decoded['message'] ?? decoded['error'];
        if (msg != null && msg.toString().trim().isNotEmpty) {
          return msg.toString().trim();
        }
      }
    } catch (_) {}
    return null;
  }

  String _isoDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
