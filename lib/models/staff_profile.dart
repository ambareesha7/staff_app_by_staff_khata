class StaffDocument {
  final String id;
  final String title;
  final String documentType;
  final String fileName;
  final String fileUrl;
  final int fileSizeBytes;
  final DateTime? uploadedAt;
  final String notes;

  const StaffDocument({
    required this.id,
    required this.title,
    required this.documentType,
    required this.fileName,
    this.fileUrl = '',
    this.fileSizeBytes = 0,
    this.uploadedAt,
    this.notes = '',
  });

  String get formattedSize {
    if (fileSizeBytes <= 0) return 'Unknown size';
    if (fileSizeBytes < 1024) return '$fileSizeBytes B';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  factory StaffDocument.fromJson(Map<String, dynamic> json) {
    return StaffDocument(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? json['documentType'] ?? 'Document').toString(),
      documentType:
          (json['documentType'] ?? json['type'] ?? 'Other').toString(),
      fileName: (json['fileName'] ?? json['file_name'] ?? '').toString(),
      fileUrl: (json['fileUrl'] ?? json['filePath'] ?? json['url'] ?? '')
          .toString(),
      fileSizeBytes: (json['fileSizeBytes'] as num?)?.toInt() ?? 0,
      uploadedAt: json['uploadedAt'] != null
          ? DateTime.tryParse(json['uploadedAt'].toString())
          : null,
      notes: (json['notes'] ?? '').toString(),
    );
  }
}

class StaffProfile {
  final String id;
  final String employeeId;
  final String name;
  final String phone;
  final String role;
  final String department;
  final String salaryType;
  final double baseSalary;
  final double expectedHoursPerDay;
  final String shiftStart;
  final String shiftEnd;
  final bool isOvertimePayEnabled;
  final double? overtimeRate;
  final DateTime? joiningDate;
  final DateTime? dateOfBirth;
  final String email;
  final String gender;
  final String bloodGroup;
  final String aadhaarNumber;
  final String panNumber;
  final String address;
  final String bankDetails;
  final String emergencyContact;
  final bool isActive;

  const StaffProfile({
    required this.id,
    required this.employeeId,
    required this.name,
    this.phone = '',
    this.role = 'Staff',
    this.department = 'General',
    this.salaryType = 'Monthly',
    this.baseSalary = 0.0,
    this.expectedHoursPerDay = 8.0,
    this.shiftStart = '09:00',
    this.shiftEnd = '18:00',
    this.isOvertimePayEnabled = true,
    this.overtimeRate,
    this.joiningDate,
    this.dateOfBirth,
    this.email = '',
    this.gender = '',
    this.bloodGroup = '',
    this.aadhaarNumber = '',
    this.panNumber = '',
    this.address = '',
    this.bankDetails = '',
    this.emergencyContact = '',
    this.isActive = true,
  });

  String get maskedAadhaar {
    final digits = aadhaarNumber.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 12) return aadhaarNumber;
    return 'XXXX XXXX ${digits.substring(8)}';
  }

  factory StaffProfile.fromJson(Map<String, dynamic> json) {
    final salaryObj = json['salary'];
    String salaryType = (json['salaryType'] ?? 'Monthly').toString();
    double baseSalary = (json['baseSalary'] as num?)?.toDouble() ?? 0.0;
    if (salaryObj is Map) {
      salaryType = (salaryObj['type'] ?? salaryType).toString();
      baseSalary = (salaryObj['amount'] as num?)?.toDouble() ?? baseSalary;
    }

    final rawSettings =
        json['settings'] is Map ? Map<String, dynamic>.from(json['settings']) : <String, dynamic>{};
    final otEnabled = (json['isOvertimePayEnabled'] as bool?) ??
        (rawSettings['isOvertimePayEnabled'] as bool?) ??
        true;
    final otRateVal =
        (json['overtimeRate'] as num?) ?? (rawSettings['overtimeRate'] as num?);

    String resolveAddress() {
      final addr = json['address'];
      if (addr is Map) {
        return [
          addr['street'],
          addr['city'],
          addr['state'],
          addr['pincode'],
        ].where((e) => e != null && e.toString().trim().isNotEmpty).join(', ');
      }
      return (addr ?? '').toString();
    }

    String resolveBank() {
      final bank = json['bank'] ?? json['bankDetails'];
      if (bank is Map) {
        final parts = <String>[
          if ((bank['bankName'] ?? '').toString().isNotEmpty)
            bank['bankName'].toString(),
          if ((bank['accountNumber'] ?? '').toString().isNotEmpty)
            'A/C ${bank['accountNumber']}',
          if ((bank['upiId'] ?? '').toString().isNotEmpty)
            'UPI: ${bank['upiId']}',
        ];
        return parts.join(' · ');
      }
      return (bank ?? '').toString();
    }

    return StaffProfile(
      id: (json['id'] ?? json['employeeId'] ?? json['user_id'] ?? '').toString(),
      employeeId:
          (json['employeeId'] ?? json['employeeCode'] ?? json['user_id'] ?? '')
              .toString(),
      name: (json['name'] ?? json['user_name'] ?? 'Employee').toString(),
      phone: (json['phone'] ?? '').toString(),
      role: (json['role'] ?? json['designation'] ?? 'Staff').toString(),
      department: (json['department'] ?? 'General').toString(),
      salaryType: salaryType,
      baseSalary: baseSalary,
      expectedHoursPerDay:
          ((json['expectedHoursPerDay'] ?? json['workHoursPerDay']) as num?)
                  ?.toDouble() ??
              8.0,
      shiftStart: (json['shiftStart'] ?? '09:00').toString(),
      shiftEnd: (json['shiftEnd'] ?? '18:00').toString(),
      isOvertimePayEnabled: otEnabled,
      overtimeRate: otRateVal?.toDouble(),
      joiningDate: json['joiningDate'] != null
          ? DateTime.tryParse(json['joiningDate'].toString())
          : null,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.tryParse(json['dateOfBirth'].toString())
          : null,
      email: (json['email'] ?? '').toString(),
      gender: (json['gender'] ?? '').toString(),
      bloodGroup: (json['bloodGroup'] ?? '').toString(),
      aadhaarNumber: (json['aadhaarNumber'] ?? '').toString(),
      panNumber: (json['panNumber'] ?? '').toString(),
      address: resolveAddress(),
      bankDetails: resolveBank(),
      emergencyContact: (json['emergencyContact'] ?? '').toString(),
      isActive: (json['isActive'] as bool?) ?? true,
    );
  }
}
