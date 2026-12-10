class StaffSalarySlip {
  final String id;
  final int month;
  final int year;
  final double payableDays;
  final int totalDays;
  final double overtimeHours;
  final double baseEarnings;
  final double overtimeEarnings;
  final double bonuses;
  final double advanceDeductions;
  final double otherDeductions;
  final double grossSalary;
  final double netPayable;
  final bool isPaid;
  final DateTime? paidAt;
  final String paymentMode;
  final String referenceNumber;

  const StaffSalarySlip({
    required this.id,
    required this.month,
    required this.year,
    this.payableDays = 0.0,
    this.totalDays = 30,
    this.overtimeHours = 0.0,
    this.baseEarnings = 0.0,
    this.overtimeEarnings = 0.0,
    this.bonuses = 0.0,
    this.advanceDeductions = 0.0,
    this.otherDeductions = 0.0,
    this.grossSalary = 0.0,
    this.netPayable = 0.0,
    this.isPaid = false,
    this.paidAt,
    this.paymentMode = '',
    this.referenceNumber = '',
  });

  String get monthLabel {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final m = (month >= 1 && month <= 12) ? months[month - 1] : 'Month $month';
    return '$m $year';
  }

  factory StaffSalarySlip.fromJson(Map<String, dynamic> json) {
    return StaffSalarySlip(
      id: (json['id'] ?? '${json['year']}-${json['month']}').toString(),
      month: (json['month'] as num?)?.toInt() ?? DateTime.now().month,
      year: (json['year'] as num?)?.toInt() ?? DateTime.now().year,
      payableDays: (json['payableDays'] as num?)?.toDouble() ?? 0.0,
      totalDays: (json['totalDays'] as num?)?.toInt() ?? 30,
      overtimeHours: (json['overtimeHours'] as num?)?.toDouble() ?? 0.0,
      baseEarnings: (json['baseEarnings'] as num?)?.toDouble() ?? 0.0,
      overtimeEarnings: (json['overtimeEarnings'] as num?)?.toDouble() ?? 0.0,
      bonuses: (json['bonuses'] as num?)?.toDouble() ?? 0.0,
      advanceDeductions: (json['advanceDeductions'] as num?)?.toDouble() ?? 0.0,
      otherDeductions: (json['otherDeductions'] as num?)?.toDouble() ?? 0.0,
      grossSalary: (json['grossSalary'] as num?)?.toDouble() ?? 0.0,
      netPayable: (json['netPayable'] as num?)?.toDouble() ?? 0.0,
      isPaid: (json['isPaid'] as bool?) ?? false,
      paidAt: json['paidAt'] != null
          ? DateTime.tryParse(json['paidAt'].toString())
          : null,
      paymentMode: (json['paymentMode'] ?? '').toString(),
      referenceNumber: (json['referenceNumber'] ?? '').toString(),
    );
  }
}

enum StaffAdvanceType { given, repaid }

class StaffAdvanceEntry {
  final String id;
  final DateTime date;
  final StaffAdvanceType type;
  final double amount;
  final String paymentMode;
  final String remarks;

  const StaffAdvanceEntry({
    required this.id,
    required this.date,
    required this.type,
    required this.amount,
    this.paymentMode = 'Cash',
    this.remarks = '',
  });

  factory StaffAdvanceEntry.fromJson(Map<String, dynamic> json) {
    final rawType = (json['type'] ?? 'given').toString().toLowerCase();
    final isRepaid = rawType.contains('repaid') || rawType.contains('credit');
    return StaffAdvanceEntry(
      id: (json['id'] ?? '').toString(),
      date: DateTime.tryParse((json['date'] ?? '').toString()) ?? DateTime.now(),
      type: isRepaid ? StaffAdvanceType.repaid : StaffAdvanceType.given,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentMode: (json['paymentMode'] ?? 'Cash').toString(),
      remarks: (json['remarks'] ?? '').toString(),
    );
  }
}

enum LeaveStatus { pending, approved, rejected }

class StaffLeaveRequest {
  final String id;
  final String leaveType;
  final DateTime fromDate;
  final DateTime toDate;
  final String reason;
  final LeaveStatus status;
  final DateTime createdAt;

  const StaffLeaveRequest({
    required this.id,
    required this.leaveType,
    required this.fromDate,
    required this.toDate,
    required this.reason,
    this.status = LeaveStatus.pending,
    required this.createdAt,
  });

  int get daysCount => toDate.difference(fromDate).inDays + 1;

  factory StaffLeaveRequest.fromJson(Map<String, dynamic> json) {
    final rawStatus = (json['status'] ?? 'pending').toString().toLowerCase();
    final status = rawStatus == 'approved'
        ? LeaveStatus.approved
        : (rawStatus == 'rejected' ? LeaveStatus.rejected : LeaveStatus.pending);
    final from =
        DateTime.tryParse((json['fromDate'] ?? '').toString()) ?? DateTime.now();
    final to = DateTime.tryParse((json['toDate'] ?? '').toString()) ?? from;
    return StaffLeaveRequest(
      id: (json['id'] ?? '').toString(),
      leaveType: (json['leaveType'] ?? 'Paid Leave').toString(),
      fromDate: DateTime(from.year, from.month, from.day),
      toDate: DateTime(to.year, to.month, to.day),
      reason: (json['reason'] ?? '').toString(),
      status: status,
      createdAt: DateTime.tryParse((json['createdAt'] ?? '').toString()) ??
          DateTime.now(),
    );
  }
}
