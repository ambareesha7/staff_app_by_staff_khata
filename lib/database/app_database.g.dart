// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SessionConfigsTable extends SessionConfigs
    with TableInfo<$SessionConfigsTable, SessionConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverBaseUrlMeta = const VerificationMeta(
    'serverBaseUrl',
  );
  @override
  late final GeneratedColumn<String> serverBaseUrl = GeneratedColumn<String>(
    'server_base_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _authTokenMeta = const VerificationMeta(
    'authToken',
  );
  @override
  late final GeneratedColumn<String> authToken = GeneratedColumn<String>(
    'auth_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _businessNameMeta = const VerificationMeta(
    'businessName',
  );
  @override
  late final GeneratedColumn<String> businessName = GeneratedColumn<String>(
    'business_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('StaffKhata'),
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('₹'),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serverBaseUrl,
    authToken,
    businessName,
    currencySymbol,
    themeMode,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('server_base_url')) {
      context.handle(
        _serverBaseUrlMeta,
        serverBaseUrl.isAcceptableOrUnknown(
          data['server_base_url']!,
          _serverBaseUrlMeta,
        ),
      );
    }
    if (data.containsKey('auth_token')) {
      context.handle(
        _authTokenMeta,
        authToken.isAcceptableOrUnknown(data['auth_token']!, _authTokenMeta),
      );
    }
    if (data.containsKey('business_name')) {
      context.handle(
        _businessNameMeta,
        businessName.isAcceptableOrUnknown(
          data['business_name']!,
          _businessNameMeta,
        ),
      );
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionConfig(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      serverBaseUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_base_url'],
      )!,
      authToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_token'],
      )!,
      businessName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_name'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $SessionConfigsTable createAlias(String alias) {
    return $SessionConfigsTable(attachedDatabase, alias);
  }
}

class SessionConfig extends DataClass implements Insertable<SessionConfig> {
  final int id;
  final String serverBaseUrl;
  final String authToken;
  final String businessName;
  final String currencySymbol;
  final String themeMode;
  final DateTime? lastSyncedAt;
  const SessionConfig({
    required this.id,
    required this.serverBaseUrl,
    required this.authToken,
    required this.businessName,
    required this.currencySymbol,
    required this.themeMode,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['server_base_url'] = Variable<String>(serverBaseUrl);
    map['auth_token'] = Variable<String>(authToken);
    map['business_name'] = Variable<String>(businessName);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['theme_mode'] = Variable<String>(themeMode);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  SessionConfigsCompanion toCompanion(bool nullToAbsent) {
    return SessionConfigsCompanion(
      id: Value(id),
      serverBaseUrl: Value(serverBaseUrl),
      authToken: Value(authToken),
      businessName: Value(businessName),
      currencySymbol: Value(currencySymbol),
      themeMode: Value(themeMode),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory SessionConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionConfig(
      id: serializer.fromJson<int>(json['id']),
      serverBaseUrl: serializer.fromJson<String>(json['serverBaseUrl']),
      authToken: serializer.fromJson<String>(json['authToken']),
      businessName: serializer.fromJson<String>(json['businessName']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'serverBaseUrl': serializer.toJson<String>(serverBaseUrl),
      'authToken': serializer.toJson<String>(authToken),
      'businessName': serializer.toJson<String>(businessName),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'themeMode': serializer.toJson<String>(themeMode),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  SessionConfig copyWith({
    int? id,
    String? serverBaseUrl,
    String? authToken,
    String? businessName,
    String? currencySymbol,
    String? themeMode,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => SessionConfig(
    id: id ?? this.id,
    serverBaseUrl: serverBaseUrl ?? this.serverBaseUrl,
    authToken: authToken ?? this.authToken,
    businessName: businessName ?? this.businessName,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    themeMode: themeMode ?? this.themeMode,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  SessionConfig copyWithCompanion(SessionConfigsCompanion data) {
    return SessionConfig(
      id: data.id.present ? data.id.value : this.id,
      serverBaseUrl: data.serverBaseUrl.present
          ? data.serverBaseUrl.value
          : this.serverBaseUrl,
      authToken: data.authToken.present ? data.authToken.value : this.authToken,
      businessName: data.businessName.present
          ? data.businessName.value
          : this.businessName,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionConfig(')
          ..write('id: $id, ')
          ..write('serverBaseUrl: $serverBaseUrl, ')
          ..write('authToken: $authToken, ')
          ..write('businessName: $businessName, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('themeMode: $themeMode, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    serverBaseUrl,
    authToken,
    businessName,
    currencySymbol,
    themeMode,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfig &&
          other.id == this.id &&
          other.serverBaseUrl == this.serverBaseUrl &&
          other.authToken == this.authToken &&
          other.businessName == this.businessName &&
          other.currencySymbol == this.currencySymbol &&
          other.themeMode == this.themeMode &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class SessionConfigsCompanion extends UpdateCompanion<SessionConfig> {
  final Value<int> id;
  final Value<String> serverBaseUrl;
  final Value<String> authToken;
  final Value<String> businessName;
  final Value<String> currencySymbol;
  final Value<String> themeMode;
  final Value<DateTime?> lastSyncedAt;
  const SessionConfigsCompanion({
    this.id = const Value.absent(),
    this.serverBaseUrl = const Value.absent(),
    this.authToken = const Value.absent(),
    this.businessName = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  SessionConfigsCompanion.insert({
    this.id = const Value.absent(),
    this.serverBaseUrl = const Value.absent(),
    this.authToken = const Value.absent(),
    this.businessName = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  static Insertable<SessionConfig> custom({
    Expression<int>? id,
    Expression<String>? serverBaseUrl,
    Expression<String>? authToken,
    Expression<String>? businessName,
    Expression<String>? currencySymbol,
    Expression<String>? themeMode,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverBaseUrl != null) 'server_base_url': serverBaseUrl,
      if (authToken != null) 'auth_token': authToken,
      if (businessName != null) 'business_name': businessName,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (themeMode != null) 'theme_mode': themeMode,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  SessionConfigsCompanion copyWith({
    Value<int>? id,
    Value<String>? serverBaseUrl,
    Value<String>? authToken,
    Value<String>? businessName,
    Value<String>? currencySymbol,
    Value<String>? themeMode,
    Value<DateTime?>? lastSyncedAt,
  }) {
    return SessionConfigsCompanion(
      id: id ?? this.id,
      serverBaseUrl: serverBaseUrl ?? this.serverBaseUrl,
      authToken: authToken ?? this.authToken,
      businessName: businessName ?? this.businessName,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      themeMode: themeMode ?? this.themeMode,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serverBaseUrl.present) {
      map['server_base_url'] = Variable<String>(serverBaseUrl.value);
    }
    if (authToken.present) {
      map['auth_token'] = Variable<String>(authToken.value);
    }
    if (businessName.present) {
      map['business_name'] = Variable<String>(businessName.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionConfigsCompanion(')
          ..write('id: $id, ')
          ..write('serverBaseUrl: $serverBaseUrl, ')
          ..write('authToken: $authToken, ')
          ..write('businessName: $businessName, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('themeMode: $themeMode, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $StaffProfilesTable extends StaffProfiles
    with TableInfo<$StaffProfilesTable, StaffProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<String> employeeId = GeneratedColumn<String>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Staff'),
  );
  static const VerificationMeta _departmentMeta = const VerificationMeta(
    'department',
  );
  @override
  late final GeneratedColumn<String> department = GeneratedColumn<String>(
    'department',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('General'),
  );
  static const VerificationMeta _salaryTypeMeta = const VerificationMeta(
    'salaryType',
  );
  @override
  late final GeneratedColumn<String> salaryType = GeneratedColumn<String>(
    'salary_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Monthly'),
  );
  static const VerificationMeta _baseSalaryMeta = const VerificationMeta(
    'baseSalary',
  );
  @override
  late final GeneratedColumn<double> baseSalary = GeneratedColumn<double>(
    'base_salary',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _expectedHoursPerDayMeta =
      const VerificationMeta('expectedHoursPerDay');
  @override
  late final GeneratedColumn<double> expectedHoursPerDay =
      GeneratedColumn<double>(
        'expected_hours_per_day',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(8.0),
      );
  static const VerificationMeta _shiftStartMeta = const VerificationMeta(
    'shiftStart',
  );
  @override
  late final GeneratedColumn<String> shiftStart = GeneratedColumn<String>(
    'shift_start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('09:00'),
  );
  static const VerificationMeta _shiftEndMeta = const VerificationMeta(
    'shiftEnd',
  );
  @override
  late final GeneratedColumn<String> shiftEnd = GeneratedColumn<String>(
    'shift_end',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('18:00'),
  );
  static const VerificationMeta _isOvertimePayEnabledMeta =
      const VerificationMeta('isOvertimePayEnabled');
  @override
  late final GeneratedColumn<bool> isOvertimePayEnabled = GeneratedColumn<bool>(
    'is_overtime_pay_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_overtime_pay_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _overtimeRateMeta = const VerificationMeta(
    'overtimeRate',
  );
  @override
  late final GeneratedColumn<double> overtimeRate = GeneratedColumn<double>(
    'overtime_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _joiningDateMeta = const VerificationMeta(
    'joiningDate',
  );
  @override
  late final GeneratedColumn<DateTime> joiningDate = GeneratedColumn<DateTime>(
    'joining_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _aadhaarNumberMeta = const VerificationMeta(
    'aadhaarNumber',
  );
  @override
  late final GeneratedColumn<String> aadhaarNumber = GeneratedColumn<String>(
    'aadhaar_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _panNumberMeta = const VerificationMeta(
    'panNumber',
  );
  @override
  late final GeneratedColumn<String> panNumber = GeneratedColumn<String>(
    'pan_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bankDetailsMeta = const VerificationMeta(
    'bankDetails',
  );
  @override
  late final GeneratedColumn<String> bankDetails = GeneratedColumn<String>(
    'bank_details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emergencyContactMeta = const VerificationMeta(
    'emergencyContact',
  );
  @override
  late final GeneratedColumn<String> emergencyContact = GeneratedColumn<String>(
    'emergency_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    employeeId,
    name,
    phone,
    role,
    department,
    salaryType,
    baseSalary,
    expectedHoursPerDay,
    shiftStart,
    shiftEnd,
    isOvertimePayEnabled,
    overtimeRate,
    joiningDate,
    dateOfBirth,
    email,
    gender,
    bloodGroup,
    aadhaarNumber,
    panNumber,
    address,
    bankDetails,
    emergencyContact,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('department')) {
      context.handle(
        _departmentMeta,
        department.isAcceptableOrUnknown(data['department']!, _departmentMeta),
      );
    }
    if (data.containsKey('salary_type')) {
      context.handle(
        _salaryTypeMeta,
        salaryType.isAcceptableOrUnknown(data['salary_type']!, _salaryTypeMeta),
      );
    }
    if (data.containsKey('base_salary')) {
      context.handle(
        _baseSalaryMeta,
        baseSalary.isAcceptableOrUnknown(data['base_salary']!, _baseSalaryMeta),
      );
    }
    if (data.containsKey('expected_hours_per_day')) {
      context.handle(
        _expectedHoursPerDayMeta,
        expectedHoursPerDay.isAcceptableOrUnknown(
          data['expected_hours_per_day']!,
          _expectedHoursPerDayMeta,
        ),
      );
    }
    if (data.containsKey('shift_start')) {
      context.handle(
        _shiftStartMeta,
        shiftStart.isAcceptableOrUnknown(data['shift_start']!, _shiftStartMeta),
      );
    }
    if (data.containsKey('shift_end')) {
      context.handle(
        _shiftEndMeta,
        shiftEnd.isAcceptableOrUnknown(data['shift_end']!, _shiftEndMeta),
      );
    }
    if (data.containsKey('is_overtime_pay_enabled')) {
      context.handle(
        _isOvertimePayEnabledMeta,
        isOvertimePayEnabled.isAcceptableOrUnknown(
          data['is_overtime_pay_enabled']!,
          _isOvertimePayEnabledMeta,
        ),
      );
    }
    if (data.containsKey('overtime_rate')) {
      context.handle(
        _overtimeRateMeta,
        overtimeRate.isAcceptableOrUnknown(
          data['overtime_rate']!,
          _overtimeRateMeta,
        ),
      );
    }
    if (data.containsKey('joining_date')) {
      context.handle(
        _joiningDateMeta,
        joiningDate.isAcceptableOrUnknown(
          data['joining_date']!,
          _joiningDateMeta,
        ),
      );
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('aadhaar_number')) {
      context.handle(
        _aadhaarNumberMeta,
        aadhaarNumber.isAcceptableOrUnknown(
          data['aadhaar_number']!,
          _aadhaarNumberMeta,
        ),
      );
    }
    if (data.containsKey('pan_number')) {
      context.handle(
        _panNumberMeta,
        panNumber.isAcceptableOrUnknown(data['pan_number']!, _panNumberMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('bank_details')) {
      context.handle(
        _bankDetailsMeta,
        bankDetails.isAcceptableOrUnknown(
          data['bank_details']!,
          _bankDetailsMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact')) {
      context.handle(
        _emergencyContactMeta,
        emergencyContact.isAcceptableOrUnknown(
          data['emergency_contact']!,
          _emergencyContactMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      department: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department'],
      )!,
      salaryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salary_type'],
      )!,
      baseSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_salary'],
      )!,
      expectedHoursPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expected_hours_per_day'],
      )!,
      shiftStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_start'],
      )!,
      shiftEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_end'],
      )!,
      isOvertimePayEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_overtime_pay_enabled'],
      )!,
      overtimeRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overtime_rate'],
      ),
      joiningDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joining_date'],
      ),
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      )!,
      aadhaarNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aadhaar_number'],
      )!,
      panNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pan_number'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      bankDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_details'],
      )!,
      emergencyContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $StaffProfilesTable createAlias(String alias) {
    return $StaffProfilesTable(attachedDatabase, alias);
  }
}

class StaffProfileRow extends DataClass implements Insertable<StaffProfileRow> {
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
  const StaffProfileRow({
    required this.id,
    required this.employeeId,
    required this.name,
    required this.phone,
    required this.role,
    required this.department,
    required this.salaryType,
    required this.baseSalary,
    required this.expectedHoursPerDay,
    required this.shiftStart,
    required this.shiftEnd,
    required this.isOvertimePayEnabled,
    this.overtimeRate,
    this.joiningDate,
    this.dateOfBirth,
    required this.email,
    required this.gender,
    required this.bloodGroup,
    required this.aadhaarNumber,
    required this.panNumber,
    required this.address,
    required this.bankDetails,
    required this.emergencyContact,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['employee_id'] = Variable<String>(employeeId);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['role'] = Variable<String>(role);
    map['department'] = Variable<String>(department);
    map['salary_type'] = Variable<String>(salaryType);
    map['base_salary'] = Variable<double>(baseSalary);
    map['expected_hours_per_day'] = Variable<double>(expectedHoursPerDay);
    map['shift_start'] = Variable<String>(shiftStart);
    map['shift_end'] = Variable<String>(shiftEnd);
    map['is_overtime_pay_enabled'] = Variable<bool>(isOvertimePayEnabled);
    if (!nullToAbsent || overtimeRate != null) {
      map['overtime_rate'] = Variable<double>(overtimeRate);
    }
    if (!nullToAbsent || joiningDate != null) {
      map['joining_date'] = Variable<DateTime>(joiningDate);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    map['email'] = Variable<String>(email);
    map['gender'] = Variable<String>(gender);
    map['blood_group'] = Variable<String>(bloodGroup);
    map['aadhaar_number'] = Variable<String>(aadhaarNumber);
    map['pan_number'] = Variable<String>(panNumber);
    map['address'] = Variable<String>(address);
    map['bank_details'] = Variable<String>(bankDetails);
    map['emergency_contact'] = Variable<String>(emergencyContact);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  StaffProfilesCompanion toCompanion(bool nullToAbsent) {
    return StaffProfilesCompanion(
      id: Value(id),
      employeeId: Value(employeeId),
      name: Value(name),
      phone: Value(phone),
      role: Value(role),
      department: Value(department),
      salaryType: Value(salaryType),
      baseSalary: Value(baseSalary),
      expectedHoursPerDay: Value(expectedHoursPerDay),
      shiftStart: Value(shiftStart),
      shiftEnd: Value(shiftEnd),
      isOvertimePayEnabled: Value(isOvertimePayEnabled),
      overtimeRate: overtimeRate == null && nullToAbsent
          ? const Value.absent()
          : Value(overtimeRate),
      joiningDate: joiningDate == null && nullToAbsent
          ? const Value.absent()
          : Value(joiningDate),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      email: Value(email),
      gender: Value(gender),
      bloodGroup: Value(bloodGroup),
      aadhaarNumber: Value(aadhaarNumber),
      panNumber: Value(panNumber),
      address: Value(address),
      bankDetails: Value(bankDetails),
      emergencyContact: Value(emergencyContact),
      isActive: Value(isActive),
    );
  }

  factory StaffProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffProfileRow(
      id: serializer.fromJson<String>(json['id']),
      employeeId: serializer.fromJson<String>(json['employeeId']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      role: serializer.fromJson<String>(json['role']),
      department: serializer.fromJson<String>(json['department']),
      salaryType: serializer.fromJson<String>(json['salaryType']),
      baseSalary: serializer.fromJson<double>(json['baseSalary']),
      expectedHoursPerDay: serializer.fromJson<double>(
        json['expectedHoursPerDay'],
      ),
      shiftStart: serializer.fromJson<String>(json['shiftStart']),
      shiftEnd: serializer.fromJson<String>(json['shiftEnd']),
      isOvertimePayEnabled: serializer.fromJson<bool>(
        json['isOvertimePayEnabled'],
      ),
      overtimeRate: serializer.fromJson<double?>(json['overtimeRate']),
      joiningDate: serializer.fromJson<DateTime?>(json['joiningDate']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      email: serializer.fromJson<String>(json['email']),
      gender: serializer.fromJson<String>(json['gender']),
      bloodGroup: serializer.fromJson<String>(json['bloodGroup']),
      aadhaarNumber: serializer.fromJson<String>(json['aadhaarNumber']),
      panNumber: serializer.fromJson<String>(json['panNumber']),
      address: serializer.fromJson<String>(json['address']),
      bankDetails: serializer.fromJson<String>(json['bankDetails']),
      emergencyContact: serializer.fromJson<String>(json['emergencyContact']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'employeeId': serializer.toJson<String>(employeeId),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'role': serializer.toJson<String>(role),
      'department': serializer.toJson<String>(department),
      'salaryType': serializer.toJson<String>(salaryType),
      'baseSalary': serializer.toJson<double>(baseSalary),
      'expectedHoursPerDay': serializer.toJson<double>(expectedHoursPerDay),
      'shiftStart': serializer.toJson<String>(shiftStart),
      'shiftEnd': serializer.toJson<String>(shiftEnd),
      'isOvertimePayEnabled': serializer.toJson<bool>(isOvertimePayEnabled),
      'overtimeRate': serializer.toJson<double?>(overtimeRate),
      'joiningDate': serializer.toJson<DateTime?>(joiningDate),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'email': serializer.toJson<String>(email),
      'gender': serializer.toJson<String>(gender),
      'bloodGroup': serializer.toJson<String>(bloodGroup),
      'aadhaarNumber': serializer.toJson<String>(aadhaarNumber),
      'panNumber': serializer.toJson<String>(panNumber),
      'address': serializer.toJson<String>(address),
      'bankDetails': serializer.toJson<String>(bankDetails),
      'emergencyContact': serializer.toJson<String>(emergencyContact),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  StaffProfileRow copyWith({
    String? id,
    String? employeeId,
    String? name,
    String? phone,
    String? role,
    String? department,
    String? salaryType,
    double? baseSalary,
    double? expectedHoursPerDay,
    String? shiftStart,
    String? shiftEnd,
    bool? isOvertimePayEnabled,
    Value<double?> overtimeRate = const Value.absent(),
    Value<DateTime?> joiningDate = const Value.absent(),
    Value<DateTime?> dateOfBirth = const Value.absent(),
    String? email,
    String? gender,
    String? bloodGroup,
    String? aadhaarNumber,
    String? panNumber,
    String? address,
    String? bankDetails,
    String? emergencyContact,
    bool? isActive,
  }) => StaffProfileRow(
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    role: role ?? this.role,
    department: department ?? this.department,
    salaryType: salaryType ?? this.salaryType,
    baseSalary: baseSalary ?? this.baseSalary,
    expectedHoursPerDay: expectedHoursPerDay ?? this.expectedHoursPerDay,
    shiftStart: shiftStart ?? this.shiftStart,
    shiftEnd: shiftEnd ?? this.shiftEnd,
    isOvertimePayEnabled: isOvertimePayEnabled ?? this.isOvertimePayEnabled,
    overtimeRate: overtimeRate.present ? overtimeRate.value : this.overtimeRate,
    joiningDate: joiningDate.present ? joiningDate.value : this.joiningDate,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    email: email ?? this.email,
    gender: gender ?? this.gender,
    bloodGroup: bloodGroup ?? this.bloodGroup,
    aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
    panNumber: panNumber ?? this.panNumber,
    address: address ?? this.address,
    bankDetails: bankDetails ?? this.bankDetails,
    emergencyContact: emergencyContact ?? this.emergencyContact,
    isActive: isActive ?? this.isActive,
  );
  StaffProfileRow copyWithCompanion(StaffProfilesCompanion data) {
    return StaffProfileRow(
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      role: data.role.present ? data.role.value : this.role,
      department: data.department.present
          ? data.department.value
          : this.department,
      salaryType: data.salaryType.present
          ? data.salaryType.value
          : this.salaryType,
      baseSalary: data.baseSalary.present
          ? data.baseSalary.value
          : this.baseSalary,
      expectedHoursPerDay: data.expectedHoursPerDay.present
          ? data.expectedHoursPerDay.value
          : this.expectedHoursPerDay,
      shiftStart: data.shiftStart.present
          ? data.shiftStart.value
          : this.shiftStart,
      shiftEnd: data.shiftEnd.present ? data.shiftEnd.value : this.shiftEnd,
      isOvertimePayEnabled: data.isOvertimePayEnabled.present
          ? data.isOvertimePayEnabled.value
          : this.isOvertimePayEnabled,
      overtimeRate: data.overtimeRate.present
          ? data.overtimeRate.value
          : this.overtimeRate,
      joiningDate: data.joiningDate.present
          ? data.joiningDate.value
          : this.joiningDate,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      email: data.email.present ? data.email.value : this.email,
      gender: data.gender.present ? data.gender.value : this.gender,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      aadhaarNumber: data.aadhaarNumber.present
          ? data.aadhaarNumber.value
          : this.aadhaarNumber,
      panNumber: data.panNumber.present ? data.panNumber.value : this.panNumber,
      address: data.address.present ? data.address.value : this.address,
      bankDetails: data.bankDetails.present
          ? data.bankDetails.value
          : this.bankDetails,
      emergencyContact: data.emergencyContact.present
          ? data.emergencyContact.value
          : this.emergencyContact,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffProfileRow(')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('department: $department, ')
          ..write('salaryType: $salaryType, ')
          ..write('baseSalary: $baseSalary, ')
          ..write('expectedHoursPerDay: $expectedHoursPerDay, ')
          ..write('shiftStart: $shiftStart, ')
          ..write('shiftEnd: $shiftEnd, ')
          ..write('isOvertimePayEnabled: $isOvertimePayEnabled, ')
          ..write('overtimeRate: $overtimeRate, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('email: $email, ')
          ..write('gender: $gender, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('aadhaarNumber: $aadhaarNumber, ')
          ..write('panNumber: $panNumber, ')
          ..write('address: $address, ')
          ..write('bankDetails: $bankDetails, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    employeeId,
    name,
    phone,
    role,
    department,
    salaryType,
    baseSalary,
    expectedHoursPerDay,
    shiftStart,
    shiftEnd,
    isOvertimePayEnabled,
    overtimeRate,
    joiningDate,
    dateOfBirth,
    email,
    gender,
    bloodGroup,
    aadhaarNumber,
    panNumber,
    address,
    bankDetails,
    emergencyContact,
    isActive,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffProfileRow &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.role == this.role &&
          other.department == this.department &&
          other.salaryType == this.salaryType &&
          other.baseSalary == this.baseSalary &&
          other.expectedHoursPerDay == this.expectedHoursPerDay &&
          other.shiftStart == this.shiftStart &&
          other.shiftEnd == this.shiftEnd &&
          other.isOvertimePayEnabled == this.isOvertimePayEnabled &&
          other.overtimeRate == this.overtimeRate &&
          other.joiningDate == this.joiningDate &&
          other.dateOfBirth == this.dateOfBirth &&
          other.email == this.email &&
          other.gender == this.gender &&
          other.bloodGroup == this.bloodGroup &&
          other.aadhaarNumber == this.aadhaarNumber &&
          other.panNumber == this.panNumber &&
          other.address == this.address &&
          other.bankDetails == this.bankDetails &&
          other.emergencyContact == this.emergencyContact &&
          other.isActive == this.isActive);
}

class StaffProfilesCompanion extends UpdateCompanion<StaffProfileRow> {
  final Value<String> id;
  final Value<String> employeeId;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> role;
  final Value<String> department;
  final Value<String> salaryType;
  final Value<double> baseSalary;
  final Value<double> expectedHoursPerDay;
  final Value<String> shiftStart;
  final Value<String> shiftEnd;
  final Value<bool> isOvertimePayEnabled;
  final Value<double?> overtimeRate;
  final Value<DateTime?> joiningDate;
  final Value<DateTime?> dateOfBirth;
  final Value<String> email;
  final Value<String> gender;
  final Value<String> bloodGroup;
  final Value<String> aadhaarNumber;
  final Value<String> panNumber;
  final Value<String> address;
  final Value<String> bankDetails;
  final Value<String> emergencyContact;
  final Value<bool> isActive;
  final Value<int> rowid;
  const StaffProfilesCompanion({
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.role = const Value.absent(),
    this.department = const Value.absent(),
    this.salaryType = const Value.absent(),
    this.baseSalary = const Value.absent(),
    this.expectedHoursPerDay = const Value.absent(),
    this.shiftStart = const Value.absent(),
    this.shiftEnd = const Value.absent(),
    this.isOvertimePayEnabled = const Value.absent(),
    this.overtimeRate = const Value.absent(),
    this.joiningDate = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.email = const Value.absent(),
    this.gender = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.aadhaarNumber = const Value.absent(),
    this.panNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.bankDetails = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaffProfilesCompanion.insert({
    required String id,
    required String employeeId,
    required String name,
    this.phone = const Value.absent(),
    this.role = const Value.absent(),
    this.department = const Value.absent(),
    this.salaryType = const Value.absent(),
    this.baseSalary = const Value.absent(),
    this.expectedHoursPerDay = const Value.absent(),
    this.shiftStart = const Value.absent(),
    this.shiftEnd = const Value.absent(),
    this.isOvertimePayEnabled = const Value.absent(),
    this.overtimeRate = const Value.absent(),
    this.joiningDate = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.email = const Value.absent(),
    this.gender = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.aadhaarNumber = const Value.absent(),
    this.panNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.bankDetails = const Value.absent(),
    this.emergencyContact = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       employeeId = Value(employeeId),
       name = Value(name);
  static Insertable<StaffProfileRow> custom({
    Expression<String>? id,
    Expression<String>? employeeId,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? role,
    Expression<String>? department,
    Expression<String>? salaryType,
    Expression<double>? baseSalary,
    Expression<double>? expectedHoursPerDay,
    Expression<String>? shiftStart,
    Expression<String>? shiftEnd,
    Expression<bool>? isOvertimePayEnabled,
    Expression<double>? overtimeRate,
    Expression<DateTime>? joiningDate,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? email,
    Expression<String>? gender,
    Expression<String>? bloodGroup,
    Expression<String>? aadhaarNumber,
    Expression<String>? panNumber,
    Expression<String>? address,
    Expression<String>? bankDetails,
    Expression<String>? emergencyContact,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (role != null) 'role': role,
      if (department != null) 'department': department,
      if (salaryType != null) 'salary_type': salaryType,
      if (baseSalary != null) 'base_salary': baseSalary,
      if (expectedHoursPerDay != null)
        'expected_hours_per_day': expectedHoursPerDay,
      if (shiftStart != null) 'shift_start': shiftStart,
      if (shiftEnd != null) 'shift_end': shiftEnd,
      if (isOvertimePayEnabled != null)
        'is_overtime_pay_enabled': isOvertimePayEnabled,
      if (overtimeRate != null) 'overtime_rate': overtimeRate,
      if (joiningDate != null) 'joining_date': joiningDate,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (email != null) 'email': email,
      if (gender != null) 'gender': gender,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (aadhaarNumber != null) 'aadhaar_number': aadhaarNumber,
      if (panNumber != null) 'pan_number': panNumber,
      if (address != null) 'address': address,
      if (bankDetails != null) 'bank_details': bankDetails,
      if (emergencyContact != null) 'emergency_contact': emergencyContact,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaffProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? employeeId,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? role,
    Value<String>? department,
    Value<String>? salaryType,
    Value<double>? baseSalary,
    Value<double>? expectedHoursPerDay,
    Value<String>? shiftStart,
    Value<String>? shiftEnd,
    Value<bool>? isOvertimePayEnabled,
    Value<double?>? overtimeRate,
    Value<DateTime?>? joiningDate,
    Value<DateTime?>? dateOfBirth,
    Value<String>? email,
    Value<String>? gender,
    Value<String>? bloodGroup,
    Value<String>? aadhaarNumber,
    Value<String>? panNumber,
    Value<String>? address,
    Value<String>? bankDetails,
    Value<String>? emergencyContact,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return StaffProfilesCompanion(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      department: department ?? this.department,
      salaryType: salaryType ?? this.salaryType,
      baseSalary: baseSalary ?? this.baseSalary,
      expectedHoursPerDay: expectedHoursPerDay ?? this.expectedHoursPerDay,
      shiftStart: shiftStart ?? this.shiftStart,
      shiftEnd: shiftEnd ?? this.shiftEnd,
      isOvertimePayEnabled: isOvertimePayEnabled ?? this.isOvertimePayEnabled,
      overtimeRate: overtimeRate ?? this.overtimeRate,
      joiningDate: joiningDate ?? this.joiningDate,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      panNumber: panNumber ?? this.panNumber,
      address: address ?? this.address,
      bankDetails: bankDetails ?? this.bankDetails,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<String>(employeeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (department.present) {
      map['department'] = Variable<String>(department.value);
    }
    if (salaryType.present) {
      map['salary_type'] = Variable<String>(salaryType.value);
    }
    if (baseSalary.present) {
      map['base_salary'] = Variable<double>(baseSalary.value);
    }
    if (expectedHoursPerDay.present) {
      map['expected_hours_per_day'] = Variable<double>(
        expectedHoursPerDay.value,
      );
    }
    if (shiftStart.present) {
      map['shift_start'] = Variable<String>(shiftStart.value);
    }
    if (shiftEnd.present) {
      map['shift_end'] = Variable<String>(shiftEnd.value);
    }
    if (isOvertimePayEnabled.present) {
      map['is_overtime_pay_enabled'] = Variable<bool>(
        isOvertimePayEnabled.value,
      );
    }
    if (overtimeRate.present) {
      map['overtime_rate'] = Variable<double>(overtimeRate.value);
    }
    if (joiningDate.present) {
      map['joining_date'] = Variable<DateTime>(joiningDate.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (aadhaarNumber.present) {
      map['aadhaar_number'] = Variable<String>(aadhaarNumber.value);
    }
    if (panNumber.present) {
      map['pan_number'] = Variable<String>(panNumber.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (bankDetails.present) {
      map['bank_details'] = Variable<String>(bankDetails.value);
    }
    if (emergencyContact.present) {
      map['emergency_contact'] = Variable<String>(emergencyContact.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffProfilesCompanion(')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('department: $department, ')
          ..write('salaryType: $salaryType, ')
          ..write('baseSalary: $baseSalary, ')
          ..write('expectedHoursPerDay: $expectedHoursPerDay, ')
          ..write('shiftStart: $shiftStart, ')
          ..write('shiftEnd: $shiftEnd, ')
          ..write('isOvertimePayEnabled: $isOvertimePayEnabled, ')
          ..write('overtimeRate: $overtimeRate, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('email: $email, ')
          ..write('gender: $gender, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('aadhaarNumber: $aadhaarNumber, ')
          ..write('panNumber: $panNumber, ')
          ..write('address: $address, ')
          ..write('bankDetails: $bankDetails, ')
          ..write('emergencyContact: $emergencyContact, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendanceEntriesTable extends AttendanceEntries
    with TableInfo<$AttendanceEntriesTable, AttendanceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checkInTimeMeta = const VerificationMeta(
    'checkInTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkInTime = GeneratedColumn<DateTime>(
    'check_in_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkOutTimeMeta = const VerificationMeta(
    'checkOutTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkOutTime = GeneratedColumn<DateTime>(
    'check_out_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overtimeHoursMeta = const VerificationMeta(
    'overtimeHours',
  );
  @override
  late final GeneratedColumn<double> overtimeHours = GeneratedColumn<double>(
    'overtime_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _verifyTypeMeta = const VerificationMeta(
    'verifyType',
  );
  @override
  late final GeneratedColumn<String> verifyType = GeneratedColumn<String>(
    'verify_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    status,
    checkInTime,
    checkOutTime,
    overtimeHours,
    remarks,
    deviceName,
    verifyType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendanceEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('check_in_time')) {
      context.handle(
        _checkInTimeMeta,
        checkInTime.isAcceptableOrUnknown(
          data['check_in_time']!,
          _checkInTimeMeta,
        ),
      );
    }
    if (data.containsKey('check_out_time')) {
      context.handle(
        _checkOutTimeMeta,
        checkOutTime.isAcceptableOrUnknown(
          data['check_out_time']!,
          _checkOutTimeMeta,
        ),
      );
    }
    if (data.containsKey('overtime_hours')) {
      context.handle(
        _overtimeHoursMeta,
        overtimeHours.isAcceptableOrUnknown(
          data['overtime_hours']!,
          _overtimeHoursMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    }
    if (data.containsKey('verify_type')) {
      context.handle(
        _verifyTypeMeta,
        verifyType.isAcceptableOrUnknown(data['verify_type']!, _verifyTypeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      checkInTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}check_in_time'],
      ),
      checkOutTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}check_out_time'],
      ),
      overtimeHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overtime_hours'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      )!,
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      )!,
      verifyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verify_type'],
      )!,
    );
  }

  @override
  $AttendanceEntriesTable createAlias(String alias) {
    return $AttendanceEntriesTable(attachedDatabase, alias);
  }
}

class AttendanceEntry extends DataClass implements Insertable<AttendanceEntry> {
  final String id;
  final DateTime date;
  final String status;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final double overtimeHours;
  final String remarks;
  final String deviceName;
  final String verifyType;
  const AttendanceEntry({
    required this.id,
    required this.date,
    required this.status,
    this.checkInTime,
    this.checkOutTime,
    required this.overtimeHours,
    required this.remarks,
    required this.deviceName,
    required this.verifyType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || checkInTime != null) {
      map['check_in_time'] = Variable<DateTime>(checkInTime);
    }
    if (!nullToAbsent || checkOutTime != null) {
      map['check_out_time'] = Variable<DateTime>(checkOutTime);
    }
    map['overtime_hours'] = Variable<double>(overtimeHours);
    map['remarks'] = Variable<String>(remarks);
    map['device_name'] = Variable<String>(deviceName);
    map['verify_type'] = Variable<String>(verifyType);
    return map;
  }

  AttendanceEntriesCompanion toCompanion(bool nullToAbsent) {
    return AttendanceEntriesCompanion(
      id: Value(id),
      date: Value(date),
      status: Value(status),
      checkInTime: checkInTime == null && nullToAbsent
          ? const Value.absent()
          : Value(checkInTime),
      checkOutTime: checkOutTime == null && nullToAbsent
          ? const Value.absent()
          : Value(checkOutTime),
      overtimeHours: Value(overtimeHours),
      remarks: Value(remarks),
      deviceName: Value(deviceName),
      verifyType: Value(verifyType),
    );
  }

  factory AttendanceEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceEntry(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      checkInTime: serializer.fromJson<DateTime?>(json['checkInTime']),
      checkOutTime: serializer.fromJson<DateTime?>(json['checkOutTime']),
      overtimeHours: serializer.fromJson<double>(json['overtimeHours']),
      remarks: serializer.fromJson<String>(json['remarks']),
      deviceName: serializer.fromJson<String>(json['deviceName']),
      verifyType: serializer.fromJson<String>(json['verifyType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'status': serializer.toJson<String>(status),
      'checkInTime': serializer.toJson<DateTime?>(checkInTime),
      'checkOutTime': serializer.toJson<DateTime?>(checkOutTime),
      'overtimeHours': serializer.toJson<double>(overtimeHours),
      'remarks': serializer.toJson<String>(remarks),
      'deviceName': serializer.toJson<String>(deviceName),
      'verifyType': serializer.toJson<String>(verifyType),
    };
  }

  AttendanceEntry copyWith({
    String? id,
    DateTime? date,
    String? status,
    Value<DateTime?> checkInTime = const Value.absent(),
    Value<DateTime?> checkOutTime = const Value.absent(),
    double? overtimeHours,
    String? remarks,
    String? deviceName,
    String? verifyType,
  }) => AttendanceEntry(
    id: id ?? this.id,
    date: date ?? this.date,
    status: status ?? this.status,
    checkInTime: checkInTime.present ? checkInTime.value : this.checkInTime,
    checkOutTime: checkOutTime.present ? checkOutTime.value : this.checkOutTime,
    overtimeHours: overtimeHours ?? this.overtimeHours,
    remarks: remarks ?? this.remarks,
    deviceName: deviceName ?? this.deviceName,
    verifyType: verifyType ?? this.verifyType,
  );
  AttendanceEntry copyWithCompanion(AttendanceEntriesCompanion data) {
    return AttendanceEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      checkInTime: data.checkInTime.present
          ? data.checkInTime.value
          : this.checkInTime,
      checkOutTime: data.checkOutTime.present
          ? data.checkOutTime.value
          : this.checkOutTime,
      overtimeHours: data.overtimeHours.present
          ? data.overtimeHours.value
          : this.overtimeHours,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      verifyType: data.verifyType.present
          ? data.verifyType.value
          : this.verifyType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('remarks: $remarks, ')
          ..write('deviceName: $deviceName, ')
          ..write('verifyType: $verifyType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    status,
    checkInTime,
    checkOutTime,
    overtimeHours,
    remarks,
    deviceName,
    verifyType,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.status == this.status &&
          other.checkInTime == this.checkInTime &&
          other.checkOutTime == this.checkOutTime &&
          other.overtimeHours == this.overtimeHours &&
          other.remarks == this.remarks &&
          other.deviceName == this.deviceName &&
          other.verifyType == this.verifyType);
}

class AttendanceEntriesCompanion extends UpdateCompanion<AttendanceEntry> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> status;
  final Value<DateTime?> checkInTime;
  final Value<DateTime?> checkOutTime;
  final Value<double> overtimeHours;
  final Value<String> remarks;
  final Value<String> deviceName;
  final Value<String> verifyType;
  final Value<int> rowid;
  const AttendanceEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.overtimeHours = const Value.absent(),
    this.remarks = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.verifyType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendanceEntriesCompanion.insert({
    required String id,
    required DateTime date,
    required String status,
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.overtimeHours = const Value.absent(),
    this.remarks = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.verifyType = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       status = Value(status);
  static Insertable<AttendanceEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? status,
    Expression<DateTime>? checkInTime,
    Expression<DateTime>? checkOutTime,
    Expression<double>? overtimeHours,
    Expression<String>? remarks,
    Expression<String>? deviceName,
    Expression<String>? verifyType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (checkInTime != null) 'check_in_time': checkInTime,
      if (checkOutTime != null) 'check_out_time': checkOutTime,
      if (overtimeHours != null) 'overtime_hours': overtimeHours,
      if (remarks != null) 'remarks': remarks,
      if (deviceName != null) 'device_name': deviceName,
      if (verifyType != null) 'verify_type': verifyType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendanceEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? status,
    Value<DateTime?>? checkInTime,
    Value<DateTime?>? checkOutTime,
    Value<double>? overtimeHours,
    Value<String>? remarks,
    Value<String>? deviceName,
    Value<String>? verifyType,
    Value<int>? rowid,
  }) {
    return AttendanceEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      status: status ?? this.status,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      overtimeHours: overtimeHours ?? this.overtimeHours,
      remarks: remarks ?? this.remarks,
      deviceName: deviceName ?? this.deviceName,
      verifyType: verifyType ?? this.verifyType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (checkInTime.present) {
      map['check_in_time'] = Variable<DateTime>(checkInTime.value);
    }
    if (checkOutTime.present) {
      map['check_out_time'] = Variable<DateTime>(checkOutTime.value);
    }
    if (overtimeHours.present) {
      map['overtime_hours'] = Variable<double>(overtimeHours.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (verifyType.present) {
      map['verify_type'] = Variable<String>(verifyType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('remarks: $remarks, ')
          ..write('deviceName: $deviceName, ')
          ..write('verifyType: $verifyType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalarySlipsTable extends SalarySlips
    with TableInfo<$SalarySlipsTable, SalarySlip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalarySlipsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payableDaysMeta = const VerificationMeta(
    'payableDays',
  );
  @override
  late final GeneratedColumn<double> payableDays = GeneratedColumn<double>(
    'payable_days',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _totalDaysMeta = const VerificationMeta(
    'totalDays',
  );
  @override
  late final GeneratedColumn<int> totalDays = GeneratedColumn<int>(
    'total_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _overtimeHoursMeta = const VerificationMeta(
    'overtimeHours',
  );
  @override
  late final GeneratedColumn<double> overtimeHours = GeneratedColumn<double>(
    'overtime_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _baseEarningsMeta = const VerificationMeta(
    'baseEarnings',
  );
  @override
  late final GeneratedColumn<double> baseEarnings = GeneratedColumn<double>(
    'base_earnings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _overtimeEarningsMeta = const VerificationMeta(
    'overtimeEarnings',
  );
  @override
  late final GeneratedColumn<double> overtimeEarnings = GeneratedColumn<double>(
    'overtime_earnings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _bonusesMeta = const VerificationMeta(
    'bonuses',
  );
  @override
  late final GeneratedColumn<double> bonuses = GeneratedColumn<double>(
    'bonuses',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _advanceDeductionsMeta = const VerificationMeta(
    'advanceDeductions',
  );
  @override
  late final GeneratedColumn<double> advanceDeductions =
      GeneratedColumn<double>(
        'advance_deductions',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _otherDeductionsMeta = const VerificationMeta(
    'otherDeductions',
  );
  @override
  late final GeneratedColumn<double> otherDeductions = GeneratedColumn<double>(
    'other_deductions',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _grossSalaryMeta = const VerificationMeta(
    'grossSalary',
  );
  @override
  late final GeneratedColumn<double> grossSalary = GeneratedColumn<double>(
    'gross_salary',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _netPayableMeta = const VerificationMeta(
    'netPayable',
  );
  @override
  late final GeneratedColumn<double> netPayable = GeneratedColumn<double>(
    'net_payable',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _isPaidMeta = const VerificationMeta('isPaid');
  @override
  late final GeneratedColumn<bool> isPaid = GeneratedColumn<bool>(
    'is_paid',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_paid" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _referenceNumberMeta = const VerificationMeta(
    'referenceNumber',
  );
  @override
  late final GeneratedColumn<String> referenceNumber = GeneratedColumn<String>(
    'reference_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    month,
    year,
    payableDays,
    totalDays,
    overtimeHours,
    baseEarnings,
    overtimeEarnings,
    bonuses,
    advanceDeductions,
    otherDeductions,
    grossSalary,
    netPayable,
    isPaid,
    paidAt,
    paymentMode,
    referenceNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_slips';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalarySlip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('payable_days')) {
      context.handle(
        _payableDaysMeta,
        payableDays.isAcceptableOrUnknown(
          data['payable_days']!,
          _payableDaysMeta,
        ),
      );
    }
    if (data.containsKey('total_days')) {
      context.handle(
        _totalDaysMeta,
        totalDays.isAcceptableOrUnknown(data['total_days']!, _totalDaysMeta),
      );
    }
    if (data.containsKey('overtime_hours')) {
      context.handle(
        _overtimeHoursMeta,
        overtimeHours.isAcceptableOrUnknown(
          data['overtime_hours']!,
          _overtimeHoursMeta,
        ),
      );
    }
    if (data.containsKey('base_earnings')) {
      context.handle(
        _baseEarningsMeta,
        baseEarnings.isAcceptableOrUnknown(
          data['base_earnings']!,
          _baseEarningsMeta,
        ),
      );
    }
    if (data.containsKey('overtime_earnings')) {
      context.handle(
        _overtimeEarningsMeta,
        overtimeEarnings.isAcceptableOrUnknown(
          data['overtime_earnings']!,
          _overtimeEarningsMeta,
        ),
      );
    }
    if (data.containsKey('bonuses')) {
      context.handle(
        _bonusesMeta,
        bonuses.isAcceptableOrUnknown(data['bonuses']!, _bonusesMeta),
      );
    }
    if (data.containsKey('advance_deductions')) {
      context.handle(
        _advanceDeductionsMeta,
        advanceDeductions.isAcceptableOrUnknown(
          data['advance_deductions']!,
          _advanceDeductionsMeta,
        ),
      );
    }
    if (data.containsKey('other_deductions')) {
      context.handle(
        _otherDeductionsMeta,
        otherDeductions.isAcceptableOrUnknown(
          data['other_deductions']!,
          _otherDeductionsMeta,
        ),
      );
    }
    if (data.containsKey('gross_salary')) {
      context.handle(
        _grossSalaryMeta,
        grossSalary.isAcceptableOrUnknown(
          data['gross_salary']!,
          _grossSalaryMeta,
        ),
      );
    }
    if (data.containsKey('net_payable')) {
      context.handle(
        _netPayableMeta,
        netPayable.isAcceptableOrUnknown(data['net_payable']!, _netPayableMeta),
      );
    }
    if (data.containsKey('is_paid')) {
      context.handle(
        _isPaidMeta,
        isPaid.isAcceptableOrUnknown(data['is_paid']!, _isPaidMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    }
    if (data.containsKey('reference_number')) {
      context.handle(
        _referenceNumberMeta,
        referenceNumber.isAcceptableOrUnknown(
          data['reference_number']!,
          _referenceNumberMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalarySlip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalarySlip(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      payableDays: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}payable_days'],
      )!,
      totalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_days'],
      )!,
      overtimeHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overtime_hours'],
      )!,
      baseEarnings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_earnings'],
      )!,
      overtimeEarnings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overtime_earnings'],
      )!,
      bonuses: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bonuses'],
      )!,
      advanceDeductions: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}advance_deductions'],
      )!,
      otherDeductions: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}other_deductions'],
      )!,
      grossSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gross_salary'],
      )!,
      netPayable: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_payable'],
      )!,
      isPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_paid'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      ),
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      referenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_number'],
      )!,
    );
  }

  @override
  $SalarySlipsTable createAlias(String alias) {
    return $SalarySlipsTable(attachedDatabase, alias);
  }
}

class SalarySlip extends DataClass implements Insertable<SalarySlip> {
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
  const SalarySlip({
    required this.id,
    required this.month,
    required this.year,
    required this.payableDays,
    required this.totalDays,
    required this.overtimeHours,
    required this.baseEarnings,
    required this.overtimeEarnings,
    required this.bonuses,
    required this.advanceDeductions,
    required this.otherDeductions,
    required this.grossSalary,
    required this.netPayable,
    required this.isPaid,
    this.paidAt,
    required this.paymentMode,
    required this.referenceNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['month'] = Variable<int>(month);
    map['year'] = Variable<int>(year);
    map['payable_days'] = Variable<double>(payableDays);
    map['total_days'] = Variable<int>(totalDays);
    map['overtime_hours'] = Variable<double>(overtimeHours);
    map['base_earnings'] = Variable<double>(baseEarnings);
    map['overtime_earnings'] = Variable<double>(overtimeEarnings);
    map['bonuses'] = Variable<double>(bonuses);
    map['advance_deductions'] = Variable<double>(advanceDeductions);
    map['other_deductions'] = Variable<double>(otherDeductions);
    map['gross_salary'] = Variable<double>(grossSalary);
    map['net_payable'] = Variable<double>(netPayable);
    map['is_paid'] = Variable<bool>(isPaid);
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<DateTime>(paidAt);
    }
    map['payment_mode'] = Variable<String>(paymentMode);
    map['reference_number'] = Variable<String>(referenceNumber);
    return map;
  }

  SalarySlipsCompanion toCompanion(bool nullToAbsent) {
    return SalarySlipsCompanion(
      id: Value(id),
      month: Value(month),
      year: Value(year),
      payableDays: Value(payableDays),
      totalDays: Value(totalDays),
      overtimeHours: Value(overtimeHours),
      baseEarnings: Value(baseEarnings),
      overtimeEarnings: Value(overtimeEarnings),
      bonuses: Value(bonuses),
      advanceDeductions: Value(advanceDeductions),
      otherDeductions: Value(otherDeductions),
      grossSalary: Value(grossSalary),
      netPayable: Value(netPayable),
      isPaid: Value(isPaid),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
      paymentMode: Value(paymentMode),
      referenceNumber: Value(referenceNumber),
    );
  }

  factory SalarySlip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalarySlip(
      id: serializer.fromJson<String>(json['id']),
      month: serializer.fromJson<int>(json['month']),
      year: serializer.fromJson<int>(json['year']),
      payableDays: serializer.fromJson<double>(json['payableDays']),
      totalDays: serializer.fromJson<int>(json['totalDays']),
      overtimeHours: serializer.fromJson<double>(json['overtimeHours']),
      baseEarnings: serializer.fromJson<double>(json['baseEarnings']),
      overtimeEarnings: serializer.fromJson<double>(json['overtimeEarnings']),
      bonuses: serializer.fromJson<double>(json['bonuses']),
      advanceDeductions: serializer.fromJson<double>(json['advanceDeductions']),
      otherDeductions: serializer.fromJson<double>(json['otherDeductions']),
      grossSalary: serializer.fromJson<double>(json['grossSalary']),
      netPayable: serializer.fromJson<double>(json['netPayable']),
      isPaid: serializer.fromJson<bool>(json['isPaid']),
      paidAt: serializer.fromJson<DateTime?>(json['paidAt']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      referenceNumber: serializer.fromJson<String>(json['referenceNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'month': serializer.toJson<int>(month),
      'year': serializer.toJson<int>(year),
      'payableDays': serializer.toJson<double>(payableDays),
      'totalDays': serializer.toJson<int>(totalDays),
      'overtimeHours': serializer.toJson<double>(overtimeHours),
      'baseEarnings': serializer.toJson<double>(baseEarnings),
      'overtimeEarnings': serializer.toJson<double>(overtimeEarnings),
      'bonuses': serializer.toJson<double>(bonuses),
      'advanceDeductions': serializer.toJson<double>(advanceDeductions),
      'otherDeductions': serializer.toJson<double>(otherDeductions),
      'grossSalary': serializer.toJson<double>(grossSalary),
      'netPayable': serializer.toJson<double>(netPayable),
      'isPaid': serializer.toJson<bool>(isPaid),
      'paidAt': serializer.toJson<DateTime?>(paidAt),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'referenceNumber': serializer.toJson<String>(referenceNumber),
    };
  }

  SalarySlip copyWith({
    String? id,
    int? month,
    int? year,
    double? payableDays,
    int? totalDays,
    double? overtimeHours,
    double? baseEarnings,
    double? overtimeEarnings,
    double? bonuses,
    double? advanceDeductions,
    double? otherDeductions,
    double? grossSalary,
    double? netPayable,
    bool? isPaid,
    Value<DateTime?> paidAt = const Value.absent(),
    String? paymentMode,
    String? referenceNumber,
  }) => SalarySlip(
    id: id ?? this.id,
    month: month ?? this.month,
    year: year ?? this.year,
    payableDays: payableDays ?? this.payableDays,
    totalDays: totalDays ?? this.totalDays,
    overtimeHours: overtimeHours ?? this.overtimeHours,
    baseEarnings: baseEarnings ?? this.baseEarnings,
    overtimeEarnings: overtimeEarnings ?? this.overtimeEarnings,
    bonuses: bonuses ?? this.bonuses,
    advanceDeductions: advanceDeductions ?? this.advanceDeductions,
    otherDeductions: otherDeductions ?? this.otherDeductions,
    grossSalary: grossSalary ?? this.grossSalary,
    netPayable: netPayable ?? this.netPayable,
    isPaid: isPaid ?? this.isPaid,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
    paymentMode: paymentMode ?? this.paymentMode,
    referenceNumber: referenceNumber ?? this.referenceNumber,
  );
  SalarySlip copyWithCompanion(SalarySlipsCompanion data) {
    return SalarySlip(
      id: data.id.present ? data.id.value : this.id,
      month: data.month.present ? data.month.value : this.month,
      year: data.year.present ? data.year.value : this.year,
      payableDays: data.payableDays.present
          ? data.payableDays.value
          : this.payableDays,
      totalDays: data.totalDays.present ? data.totalDays.value : this.totalDays,
      overtimeHours: data.overtimeHours.present
          ? data.overtimeHours.value
          : this.overtimeHours,
      baseEarnings: data.baseEarnings.present
          ? data.baseEarnings.value
          : this.baseEarnings,
      overtimeEarnings: data.overtimeEarnings.present
          ? data.overtimeEarnings.value
          : this.overtimeEarnings,
      bonuses: data.bonuses.present ? data.bonuses.value : this.bonuses,
      advanceDeductions: data.advanceDeductions.present
          ? data.advanceDeductions.value
          : this.advanceDeductions,
      otherDeductions: data.otherDeductions.present
          ? data.otherDeductions.value
          : this.otherDeductions,
      grossSalary: data.grossSalary.present
          ? data.grossSalary.value
          : this.grossSalary,
      netPayable: data.netPayable.present
          ? data.netPayable.value
          : this.netPayable,
      isPaid: data.isPaid.present ? data.isPaid.value : this.isPaid,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      referenceNumber: data.referenceNumber.present
          ? data.referenceNumber.value
          : this.referenceNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalarySlip(')
          ..write('id: $id, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('payableDays: $payableDays, ')
          ..write('totalDays: $totalDays, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('baseEarnings: $baseEarnings, ')
          ..write('overtimeEarnings: $overtimeEarnings, ')
          ..write('bonuses: $bonuses, ')
          ..write('advanceDeductions: $advanceDeductions, ')
          ..write('otherDeductions: $otherDeductions, ')
          ..write('grossSalary: $grossSalary, ')
          ..write('netPayable: $netPayable, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('referenceNumber: $referenceNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    month,
    year,
    payableDays,
    totalDays,
    overtimeHours,
    baseEarnings,
    overtimeEarnings,
    bonuses,
    advanceDeductions,
    otherDeductions,
    grossSalary,
    netPayable,
    isPaid,
    paidAt,
    paymentMode,
    referenceNumber,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalarySlip &&
          other.id == this.id &&
          other.month == this.month &&
          other.year == this.year &&
          other.payableDays == this.payableDays &&
          other.totalDays == this.totalDays &&
          other.overtimeHours == this.overtimeHours &&
          other.baseEarnings == this.baseEarnings &&
          other.overtimeEarnings == this.overtimeEarnings &&
          other.bonuses == this.bonuses &&
          other.advanceDeductions == this.advanceDeductions &&
          other.otherDeductions == this.otherDeductions &&
          other.grossSalary == this.grossSalary &&
          other.netPayable == this.netPayable &&
          other.isPaid == this.isPaid &&
          other.paidAt == this.paidAt &&
          other.paymentMode == this.paymentMode &&
          other.referenceNumber == this.referenceNumber);
}

class SalarySlipsCompanion extends UpdateCompanion<SalarySlip> {
  final Value<String> id;
  final Value<int> month;
  final Value<int> year;
  final Value<double> payableDays;
  final Value<int> totalDays;
  final Value<double> overtimeHours;
  final Value<double> baseEarnings;
  final Value<double> overtimeEarnings;
  final Value<double> bonuses;
  final Value<double> advanceDeductions;
  final Value<double> otherDeductions;
  final Value<double> grossSalary;
  final Value<double> netPayable;
  final Value<bool> isPaid;
  final Value<DateTime?> paidAt;
  final Value<String> paymentMode;
  final Value<String> referenceNumber;
  final Value<int> rowid;
  const SalarySlipsCompanion({
    this.id = const Value.absent(),
    this.month = const Value.absent(),
    this.year = const Value.absent(),
    this.payableDays = const Value.absent(),
    this.totalDays = const Value.absent(),
    this.overtimeHours = const Value.absent(),
    this.baseEarnings = const Value.absent(),
    this.overtimeEarnings = const Value.absent(),
    this.bonuses = const Value.absent(),
    this.advanceDeductions = const Value.absent(),
    this.otherDeductions = const Value.absent(),
    this.grossSalary = const Value.absent(),
    this.netPayable = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalarySlipsCompanion.insert({
    required String id,
    required int month,
    required int year,
    this.payableDays = const Value.absent(),
    this.totalDays = const Value.absent(),
    this.overtimeHours = const Value.absent(),
    this.baseEarnings = const Value.absent(),
    this.overtimeEarnings = const Value.absent(),
    this.bonuses = const Value.absent(),
    this.advanceDeductions = const Value.absent(),
    this.otherDeductions = const Value.absent(),
    this.grossSalary = const Value.absent(),
    this.netPayable = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       month = Value(month),
       year = Value(year);
  static Insertable<SalarySlip> custom({
    Expression<String>? id,
    Expression<int>? month,
    Expression<int>? year,
    Expression<double>? payableDays,
    Expression<int>? totalDays,
    Expression<double>? overtimeHours,
    Expression<double>? baseEarnings,
    Expression<double>? overtimeEarnings,
    Expression<double>? bonuses,
    Expression<double>? advanceDeductions,
    Expression<double>? otherDeductions,
    Expression<double>? grossSalary,
    Expression<double>? netPayable,
    Expression<bool>? isPaid,
    Expression<DateTime>? paidAt,
    Expression<String>? paymentMode,
    Expression<String>? referenceNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (month != null) 'month': month,
      if (year != null) 'year': year,
      if (payableDays != null) 'payable_days': payableDays,
      if (totalDays != null) 'total_days': totalDays,
      if (overtimeHours != null) 'overtime_hours': overtimeHours,
      if (baseEarnings != null) 'base_earnings': baseEarnings,
      if (overtimeEarnings != null) 'overtime_earnings': overtimeEarnings,
      if (bonuses != null) 'bonuses': bonuses,
      if (advanceDeductions != null) 'advance_deductions': advanceDeductions,
      if (otherDeductions != null) 'other_deductions': otherDeductions,
      if (grossSalary != null) 'gross_salary': grossSalary,
      if (netPayable != null) 'net_payable': netPayable,
      if (isPaid != null) 'is_paid': isPaid,
      if (paidAt != null) 'paid_at': paidAt,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalarySlipsCompanion copyWith({
    Value<String>? id,
    Value<int>? month,
    Value<int>? year,
    Value<double>? payableDays,
    Value<int>? totalDays,
    Value<double>? overtimeHours,
    Value<double>? baseEarnings,
    Value<double>? overtimeEarnings,
    Value<double>? bonuses,
    Value<double>? advanceDeductions,
    Value<double>? otherDeductions,
    Value<double>? grossSalary,
    Value<double>? netPayable,
    Value<bool>? isPaid,
    Value<DateTime?>? paidAt,
    Value<String>? paymentMode,
    Value<String>? referenceNumber,
    Value<int>? rowid,
  }) {
    return SalarySlipsCompanion(
      id: id ?? this.id,
      month: month ?? this.month,
      year: year ?? this.year,
      payableDays: payableDays ?? this.payableDays,
      totalDays: totalDays ?? this.totalDays,
      overtimeHours: overtimeHours ?? this.overtimeHours,
      baseEarnings: baseEarnings ?? this.baseEarnings,
      overtimeEarnings: overtimeEarnings ?? this.overtimeEarnings,
      bonuses: bonuses ?? this.bonuses,
      advanceDeductions: advanceDeductions ?? this.advanceDeductions,
      otherDeductions: otherDeductions ?? this.otherDeductions,
      grossSalary: grossSalary ?? this.grossSalary,
      netPayable: netPayable ?? this.netPayable,
      isPaid: isPaid ?? this.isPaid,
      paidAt: paidAt ?? this.paidAt,
      paymentMode: paymentMode ?? this.paymentMode,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (payableDays.present) {
      map['payable_days'] = Variable<double>(payableDays.value);
    }
    if (totalDays.present) {
      map['total_days'] = Variable<int>(totalDays.value);
    }
    if (overtimeHours.present) {
      map['overtime_hours'] = Variable<double>(overtimeHours.value);
    }
    if (baseEarnings.present) {
      map['base_earnings'] = Variable<double>(baseEarnings.value);
    }
    if (overtimeEarnings.present) {
      map['overtime_earnings'] = Variable<double>(overtimeEarnings.value);
    }
    if (bonuses.present) {
      map['bonuses'] = Variable<double>(bonuses.value);
    }
    if (advanceDeductions.present) {
      map['advance_deductions'] = Variable<double>(advanceDeductions.value);
    }
    if (otherDeductions.present) {
      map['other_deductions'] = Variable<double>(otherDeductions.value);
    }
    if (grossSalary.present) {
      map['gross_salary'] = Variable<double>(grossSalary.value);
    }
    if (netPayable.present) {
      map['net_payable'] = Variable<double>(netPayable.value);
    }
    if (isPaid.present) {
      map['is_paid'] = Variable<bool>(isPaid.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (referenceNumber.present) {
      map['reference_number'] = Variable<String>(referenceNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalarySlipsCompanion(')
          ..write('id: $id, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('payableDays: $payableDays, ')
          ..write('totalDays: $totalDays, ')
          ..write('overtimeHours: $overtimeHours, ')
          ..write('baseEarnings: $baseEarnings, ')
          ..write('overtimeEarnings: $overtimeEarnings, ')
          ..write('bonuses: $bonuses, ')
          ..write('advanceDeductions: $advanceDeductions, ')
          ..write('otherDeductions: $otherDeductions, ')
          ..write('grossSalary: $grossSalary, ')
          ..write('netPayable: $netPayable, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdvanceEntriesTable extends AdvanceEntries
    with TableInfo<$AdvanceEntriesTable, AdvanceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdvanceEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Cash'),
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    type,
    amount,
    paymentMode,
    remarks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'advance_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdvanceEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdvanceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdvanceEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      )!,
    );
  }

  @override
  $AdvanceEntriesTable createAlias(String alias) {
    return $AdvanceEntriesTable(attachedDatabase, alias);
  }
}

class AdvanceEntry extends DataClass implements Insertable<AdvanceEntry> {
  final String id;
  final DateTime date;
  final String type;
  final double amount;
  final String paymentMode;
  final String remarks;
  const AdvanceEntry({
    required this.id,
    required this.date,
    required this.type,
    required this.amount,
    required this.paymentMode,
    required this.remarks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['type'] = Variable<String>(type);
    map['amount'] = Variable<double>(amount);
    map['payment_mode'] = Variable<String>(paymentMode);
    map['remarks'] = Variable<String>(remarks);
    return map;
  }

  AdvanceEntriesCompanion toCompanion(bool nullToAbsent) {
    return AdvanceEntriesCompanion(
      id: Value(id),
      date: Value(date),
      type: Value(type),
      amount: Value(amount),
      paymentMode: Value(paymentMode),
      remarks: Value(remarks),
    );
  }

  factory AdvanceEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdvanceEntry(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      type: serializer.fromJson<String>(json['type']),
      amount: serializer.fromJson<double>(json['amount']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      remarks: serializer.fromJson<String>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'type': serializer.toJson<String>(type),
      'amount': serializer.toJson<double>(amount),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'remarks': serializer.toJson<String>(remarks),
    };
  }

  AdvanceEntry copyWith({
    String? id,
    DateTime? date,
    String? type,
    double? amount,
    String? paymentMode,
    String? remarks,
  }) => AdvanceEntry(
    id: id ?? this.id,
    date: date ?? this.date,
    type: type ?? this.type,
    amount: amount ?? this.amount,
    paymentMode: paymentMode ?? this.paymentMode,
    remarks: remarks ?? this.remarks,
  );
  AdvanceEntry copyWithCompanion(AdvanceEntriesCompanion data) {
    return AdvanceEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      type: data.type.present ? data.type.value : this.type,
      amount: data.amount.present ? data.amount.value : this.amount,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdvanceEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, type, amount, paymentMode, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdvanceEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.type == this.type &&
          other.amount == this.amount &&
          other.paymentMode == this.paymentMode &&
          other.remarks == this.remarks);
}

class AdvanceEntriesCompanion extends UpdateCompanion<AdvanceEntry> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> type;
  final Value<double> amount;
  final Value<String> paymentMode;
  final Value<String> remarks;
  final Value<int> rowid;
  const AdvanceEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.type = const Value.absent(),
    this.amount = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdvanceEntriesCompanion.insert({
    required String id,
    required DateTime date,
    required String type,
    required double amount,
    this.paymentMode = const Value.absent(),
    this.remarks = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       type = Value(type),
       amount = Value(amount);
  static Insertable<AdvanceEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? type,
    Expression<double>? amount,
    Expression<String>? paymentMode,
    Expression<String>? remarks,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (type != null) 'type': type,
      if (amount != null) 'amount': amount,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (remarks != null) 'remarks': remarks,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdvanceEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? type,
    Value<double>? amount,
    Value<String>? paymentMode,
    Value<String>? remarks,
    Value<int>? rowid,
  }) {
    return AdvanceEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      paymentMode: paymentMode ?? this.paymentMode,
      remarks: remarks ?? this.remarks,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdvanceEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('amount: $amount, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('remarks: $remarks, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StaffDocumentsTable extends StaffDocuments
    with TableInfo<$StaffDocumentsTable, StaffDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentTypeMeta = const VerificationMeta(
    'documentType',
  );
  @override
  late final GeneratedColumn<String> documentType = GeneratedColumn<String>(
    'document_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileUrlMeta = const VerificationMeta(
    'fileUrl',
  );
  @override
  late final GeneratedColumn<String> fileUrl = GeneratedColumn<String>(
    'file_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fileSizeBytesMeta = const VerificationMeta(
    'fileSizeBytes',
  );
  @override
  late final GeneratedColumn<int> fileSizeBytes = GeneratedColumn<int>(
    'file_size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _uploadedAtMeta = const VerificationMeta(
    'uploadedAt',
  );
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
    'uploaded_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    documentType,
    fileName,
    fileUrl,
    fileSizeBytes,
    uploadedAt,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('document_type')) {
      context.handle(
        _documentTypeMeta,
        documentType.isAcceptableOrUnknown(
          data['document_type']!,
          _documentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentTypeMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_url')) {
      context.handle(
        _fileUrlMeta,
        fileUrl.isAcceptableOrUnknown(data['file_url']!, _fileUrlMeta),
      );
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
        _fileSizeBytesMeta,
        fileSizeBytes.isAcceptableOrUnknown(
          data['file_size_bytes']!,
          _fileSizeBytesMeta,
        ),
      );
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
        _uploadedAtMeta,
        uploadedAt.isAcceptableOrUnknown(data['uploaded_at']!, _uploadedAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffDocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      documentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_type'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      fileUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_url'],
      )!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size_bytes'],
      )!,
      uploadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}uploaded_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $StaffDocumentsTable createAlias(String alias) {
    return $StaffDocumentsTable(attachedDatabase, alias);
  }
}

class StaffDocumentRow extends DataClass
    implements Insertable<StaffDocumentRow> {
  final String id;
  final String title;
  final String documentType;
  final String fileName;
  final String fileUrl;
  final int fileSizeBytes;
  final DateTime? uploadedAt;
  final String notes;
  const StaffDocumentRow({
    required this.id,
    required this.title,
    required this.documentType,
    required this.fileName,
    required this.fileUrl,
    required this.fileSizeBytes,
    this.uploadedAt,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['document_type'] = Variable<String>(documentType);
    map['file_name'] = Variable<String>(fileName);
    map['file_url'] = Variable<String>(fileUrl);
    map['file_size_bytes'] = Variable<int>(fileSizeBytes);
    if (!nullToAbsent || uploadedAt != null) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    }
    map['notes'] = Variable<String>(notes);
    return map;
  }

  StaffDocumentsCompanion toCompanion(bool nullToAbsent) {
    return StaffDocumentsCompanion(
      id: Value(id),
      title: Value(title),
      documentType: Value(documentType),
      fileName: Value(fileName),
      fileUrl: Value(fileUrl),
      fileSizeBytes: Value(fileSizeBytes),
      uploadedAt: uploadedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(uploadedAt),
      notes: Value(notes),
    );
  }

  factory StaffDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffDocumentRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      documentType: serializer.fromJson<String>(json['documentType']),
      fileName: serializer.fromJson<String>(json['fileName']),
      fileUrl: serializer.fromJson<String>(json['fileUrl']),
      fileSizeBytes: serializer.fromJson<int>(json['fileSizeBytes']),
      uploadedAt: serializer.fromJson<DateTime?>(json['uploadedAt']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'documentType': serializer.toJson<String>(documentType),
      'fileName': serializer.toJson<String>(fileName),
      'fileUrl': serializer.toJson<String>(fileUrl),
      'fileSizeBytes': serializer.toJson<int>(fileSizeBytes),
      'uploadedAt': serializer.toJson<DateTime?>(uploadedAt),
      'notes': serializer.toJson<String>(notes),
    };
  }

  StaffDocumentRow copyWith({
    String? id,
    String? title,
    String? documentType,
    String? fileName,
    String? fileUrl,
    int? fileSizeBytes,
    Value<DateTime?> uploadedAt = const Value.absent(),
    String? notes,
  }) => StaffDocumentRow(
    id: id ?? this.id,
    title: title ?? this.title,
    documentType: documentType ?? this.documentType,
    fileName: fileName ?? this.fileName,
    fileUrl: fileUrl ?? this.fileUrl,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    uploadedAt: uploadedAt.present ? uploadedAt.value : this.uploadedAt,
    notes: notes ?? this.notes,
  );
  StaffDocumentRow copyWithCompanion(StaffDocumentsCompanion data) {
    return StaffDocumentRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      fileUrl: data.fileUrl.present ? data.fileUrl.value : this.fileUrl,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      uploadedAt: data.uploadedAt.present
          ? data.uploadedAt.value
          : this.uploadedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffDocumentRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('documentType: $documentType, ')
          ..write('fileName: $fileName, ')
          ..write('fileUrl: $fileUrl, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    documentType,
    fileName,
    fileUrl,
    fileSizeBytes,
    uploadedAt,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffDocumentRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.documentType == this.documentType &&
          other.fileName == this.fileName &&
          other.fileUrl == this.fileUrl &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.uploadedAt == this.uploadedAt &&
          other.notes == this.notes);
}

class StaffDocumentsCompanion extends UpdateCompanion<StaffDocumentRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> documentType;
  final Value<String> fileName;
  final Value<String> fileUrl;
  final Value<int> fileSizeBytes;
  final Value<DateTime?> uploadedAt;
  final Value<String> notes;
  final Value<int> rowid;
  const StaffDocumentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.documentType = const Value.absent(),
    this.fileName = const Value.absent(),
    this.fileUrl = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaffDocumentsCompanion.insert({
    required String id,
    required String title,
    required String documentType,
    required String fileName,
    this.fileUrl = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       documentType = Value(documentType),
       fileName = Value(fileName);
  static Insertable<StaffDocumentRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? documentType,
    Expression<String>? fileName,
    Expression<String>? fileUrl,
    Expression<int>? fileSizeBytes,
    Expression<DateTime>? uploadedAt,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (documentType != null) 'document_type': documentType,
      if (fileName != null) 'file_name': fileName,
      if (fileUrl != null) 'file_url': fileUrl,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaffDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? documentType,
    Value<String>? fileName,
    Value<String>? fileUrl,
    Value<int>? fileSizeBytes,
    Value<DateTime?>? uploadedAt,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return StaffDocumentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      documentType: documentType ?? this.documentType,
      fileName: fileName ?? this.fileName,
      fileUrl: fileUrl ?? this.fileUrl,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(documentType.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (fileUrl.present) {
      map['file_url'] = Variable<String>(fileUrl.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<int>(fileSizeBytes.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('documentType: $documentType, ')
          ..write('fileName: $fileName, ')
          ..write('fileUrl: $fileUrl, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LeaveRequestsTable extends LeaveRequests
    with TableInfo<$LeaveRequestsTable, LeaveRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LeaveRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leaveTypeMeta = const VerificationMeta(
    'leaveType',
  );
  @override
  late final GeneratedColumn<String> leaveType = GeneratedColumn<String>(
    'leave_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromDateMeta = const VerificationMeta(
    'fromDate',
  );
  @override
  late final GeneratedColumn<DateTime> fromDate = GeneratedColumn<DateTime>(
    'from_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toDateMeta = const VerificationMeta('toDate');
  @override
  late final GeneratedColumn<DateTime> toDate = GeneratedColumn<DateTime>(
    'to_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    leaveType,
    fromDate,
    toDate,
    reason,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'leave_requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<LeaveRequest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('leave_type')) {
      context.handle(
        _leaveTypeMeta,
        leaveType.isAcceptableOrUnknown(data['leave_type']!, _leaveTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_leaveTypeMeta);
    }
    if (data.containsKey('from_date')) {
      context.handle(
        _fromDateMeta,
        fromDate.isAcceptableOrUnknown(data['from_date']!, _fromDateMeta),
      );
    } else if (isInserting) {
      context.missing(_fromDateMeta);
    }
    if (data.containsKey('to_date')) {
      context.handle(
        _toDateMeta,
        toDate.isAcceptableOrUnknown(data['to_date']!, _toDateMeta),
      );
    } else if (isInserting) {
      context.missing(_toDateMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LeaveRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LeaveRequest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      leaveType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leave_type'],
      )!,
      fromDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}from_date'],
      )!,
      toDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}to_date'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LeaveRequestsTable createAlias(String alias) {
    return $LeaveRequestsTable(attachedDatabase, alias);
  }
}

class LeaveRequest extends DataClass implements Insertable<LeaveRequest> {
  final String id;
  final String leaveType;
  final DateTime fromDate;
  final DateTime toDate;
  final String reason;
  final String status;
  final DateTime createdAt;
  const LeaveRequest({
    required this.id,
    required this.leaveType,
    required this.fromDate,
    required this.toDate,
    required this.reason,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['leave_type'] = Variable<String>(leaveType);
    map['from_date'] = Variable<DateTime>(fromDate);
    map['to_date'] = Variable<DateTime>(toDate);
    map['reason'] = Variable<String>(reason);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LeaveRequestsCompanion toCompanion(bool nullToAbsent) {
    return LeaveRequestsCompanion(
      id: Value(id),
      leaveType: Value(leaveType),
      fromDate: Value(fromDate),
      toDate: Value(toDate),
      reason: Value(reason),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory LeaveRequest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LeaveRequest(
      id: serializer.fromJson<String>(json['id']),
      leaveType: serializer.fromJson<String>(json['leaveType']),
      fromDate: serializer.fromJson<DateTime>(json['fromDate']),
      toDate: serializer.fromJson<DateTime>(json['toDate']),
      reason: serializer.fromJson<String>(json['reason']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'leaveType': serializer.toJson<String>(leaveType),
      'fromDate': serializer.toJson<DateTime>(fromDate),
      'toDate': serializer.toJson<DateTime>(toDate),
      'reason': serializer.toJson<String>(reason),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LeaveRequest copyWith({
    String? id,
    String? leaveType,
    DateTime? fromDate,
    DateTime? toDate,
    String? reason,
    String? status,
    DateTime? createdAt,
  }) => LeaveRequest(
    id: id ?? this.id,
    leaveType: leaveType ?? this.leaveType,
    fromDate: fromDate ?? this.fromDate,
    toDate: toDate ?? this.toDate,
    reason: reason ?? this.reason,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  LeaveRequest copyWithCompanion(LeaveRequestsCompanion data) {
    return LeaveRequest(
      id: data.id.present ? data.id.value : this.id,
      leaveType: data.leaveType.present ? data.leaveType.value : this.leaveType,
      fromDate: data.fromDate.present ? data.fromDate.value : this.fromDate,
      toDate: data.toDate.present ? data.toDate.value : this.toDate,
      reason: data.reason.present ? data.reason.value : this.reason,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LeaveRequest(')
          ..write('id: $id, ')
          ..write('leaveType: $leaveType, ')
          ..write('fromDate: $fromDate, ')
          ..write('toDate: $toDate, ')
          ..write('reason: $reason, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, leaveType, fromDate, toDate, reason, status, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LeaveRequest &&
          other.id == this.id &&
          other.leaveType == this.leaveType &&
          other.fromDate == this.fromDate &&
          other.toDate == this.toDate &&
          other.reason == this.reason &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class LeaveRequestsCompanion extends UpdateCompanion<LeaveRequest> {
  final Value<String> id;
  final Value<String> leaveType;
  final Value<DateTime> fromDate;
  final Value<DateTime> toDate;
  final Value<String> reason;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LeaveRequestsCompanion({
    this.id = const Value.absent(),
    this.leaveType = const Value.absent(),
    this.fromDate = const Value.absent(),
    this.toDate = const Value.absent(),
    this.reason = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LeaveRequestsCompanion.insert({
    required String id,
    required String leaveType,
    required DateTime fromDate,
    required DateTime toDate,
    required String reason,
    required String status,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       leaveType = Value(leaveType),
       fromDate = Value(fromDate),
       toDate = Value(toDate),
       reason = Value(reason),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<LeaveRequest> custom({
    Expression<String>? id,
    Expression<String>? leaveType,
    Expression<DateTime>? fromDate,
    Expression<DateTime>? toDate,
    Expression<String>? reason,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (leaveType != null) 'leave_type': leaveType,
      if (fromDate != null) 'from_date': fromDate,
      if (toDate != null) 'to_date': toDate,
      if (reason != null) 'reason': reason,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LeaveRequestsCompanion copyWith({
    Value<String>? id,
    Value<String>? leaveType,
    Value<DateTime>? fromDate,
    Value<DateTime>? toDate,
    Value<String>? reason,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LeaveRequestsCompanion(
      id: id ?? this.id,
      leaveType: leaveType ?? this.leaveType,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (leaveType.present) {
      map['leave_type'] = Variable<String>(leaveType.value);
    }
    if (fromDate.present) {
      map['from_date'] = Variable<DateTime>(fromDate.value);
    }
    if (toDate.present) {
      map['to_date'] = Variable<DateTime>(toDate.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LeaveRequestsCompanion(')
          ..write('id: $id, ')
          ..write('leaveType: $leaveType, ')
          ..write('fromDate: $fromDate, ')
          ..write('toDate: $toDate, ')
          ..write('reason: $reason, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EnrolledFacesTable extends EnrolledFaces
    with TableInfo<$EnrolledFacesTable, EnrolledFace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnrolledFacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<String> employeeId = GeneratedColumn<String>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signatureJsonMeta = const VerificationMeta(
    'signatureJson',
  );
  @override
  late final GeneratedColumn<String> signatureJson = GeneratedColumn<String>(
    'signature_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enrolledAtMeta = const VerificationMeta(
    'enrolledAt',
  );
  @override
  late final GeneratedColumn<DateTime> enrolledAt = GeneratedColumn<DateTime>(
    'enrolled_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [employeeId, signatureJson, enrolledAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'enrolled_faces';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnrolledFace> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('signature_json')) {
      context.handle(
        _signatureJsonMeta,
        signatureJson.isAcceptableOrUnknown(
          data['signature_json']!,
          _signatureJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_signatureJsonMeta);
    }
    if (data.containsKey('enrolled_at')) {
      context.handle(
        _enrolledAtMeta,
        enrolledAt.isAcceptableOrUnknown(data['enrolled_at']!, _enrolledAtMeta),
      );
    } else if (isInserting) {
      context.missing(_enrolledAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {employeeId};
  @override
  EnrolledFace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnrolledFace(
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_id'],
      )!,
      signatureJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_json'],
      )!,
      enrolledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}enrolled_at'],
      )!,
    );
  }

  @override
  $EnrolledFacesTable createAlias(String alias) {
    return $EnrolledFacesTable(attachedDatabase, alias);
  }
}

class EnrolledFace extends DataClass implements Insertable<EnrolledFace> {
  final String employeeId;
  final String signatureJson;
  final DateTime enrolledAt;
  const EnrolledFace({
    required this.employeeId,
    required this.signatureJson,
    required this.enrolledAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['employee_id'] = Variable<String>(employeeId);
    map['signature_json'] = Variable<String>(signatureJson);
    map['enrolled_at'] = Variable<DateTime>(enrolledAt);
    return map;
  }

  EnrolledFacesCompanion toCompanion(bool nullToAbsent) {
    return EnrolledFacesCompanion(
      employeeId: Value(employeeId),
      signatureJson: Value(signatureJson),
      enrolledAt: Value(enrolledAt),
    );
  }

  factory EnrolledFace.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnrolledFace(
      employeeId: serializer.fromJson<String>(json['employeeId']),
      signatureJson: serializer.fromJson<String>(json['signatureJson']),
      enrolledAt: serializer.fromJson<DateTime>(json['enrolledAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'employeeId': serializer.toJson<String>(employeeId),
      'signatureJson': serializer.toJson<String>(signatureJson),
      'enrolledAt': serializer.toJson<DateTime>(enrolledAt),
    };
  }

  EnrolledFace copyWith({
    String? employeeId,
    String? signatureJson,
    DateTime? enrolledAt,
  }) => EnrolledFace(
    employeeId: employeeId ?? this.employeeId,
    signatureJson: signatureJson ?? this.signatureJson,
    enrolledAt: enrolledAt ?? this.enrolledAt,
  );
  EnrolledFace copyWithCompanion(EnrolledFacesCompanion data) {
    return EnrolledFace(
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      signatureJson: data.signatureJson.present
          ? data.signatureJson.value
          : this.signatureJson,
      enrolledAt: data.enrolledAt.present
          ? data.enrolledAt.value
          : this.enrolledAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnrolledFace(')
          ..write('employeeId: $employeeId, ')
          ..write('signatureJson: $signatureJson, ')
          ..write('enrolledAt: $enrolledAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(employeeId, signatureJson, enrolledAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnrolledFace &&
          other.employeeId == this.employeeId &&
          other.signatureJson == this.signatureJson &&
          other.enrolledAt == this.enrolledAt);
}

class EnrolledFacesCompanion extends UpdateCompanion<EnrolledFace> {
  final Value<String> employeeId;
  final Value<String> signatureJson;
  final Value<DateTime> enrolledAt;
  final Value<int> rowid;
  const EnrolledFacesCompanion({
    this.employeeId = const Value.absent(),
    this.signatureJson = const Value.absent(),
    this.enrolledAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EnrolledFacesCompanion.insert({
    required String employeeId,
    required String signatureJson,
    required DateTime enrolledAt,
    this.rowid = const Value.absent(),
  }) : employeeId = Value(employeeId),
       signatureJson = Value(signatureJson),
       enrolledAt = Value(enrolledAt);
  static Insertable<EnrolledFace> custom({
    Expression<String>? employeeId,
    Expression<String>? signatureJson,
    Expression<DateTime>? enrolledAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (employeeId != null) 'employee_id': employeeId,
      if (signatureJson != null) 'signature_json': signatureJson,
      if (enrolledAt != null) 'enrolled_at': enrolledAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EnrolledFacesCompanion copyWith({
    Value<String>? employeeId,
    Value<String>? signatureJson,
    Value<DateTime>? enrolledAt,
    Value<int>? rowid,
  }) {
    return EnrolledFacesCompanion(
      employeeId: employeeId ?? this.employeeId,
      signatureJson: signatureJson ?? this.signatureJson,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (employeeId.present) {
      map['employee_id'] = Variable<String>(employeeId.value);
    }
    if (signatureJson.present) {
      map['signature_json'] = Variable<String>(signatureJson.value);
    }
    if (enrolledAt.present) {
      map['enrolled_at'] = Variable<DateTime>(enrolledAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnrolledFacesCompanion(')
          ..write('employeeId: $employeeId, ')
          ..write('signatureJson: $signatureJson, ')
          ..write('enrolledAt: $enrolledAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PunchLogsTable extends PunchLogs
    with TableInfo<$PunchLogsTable, PunchLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PunchLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<String> employeeId = GeneratedColumn<String>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCheckInMeta = const VerificationMeta(
    'isCheckIn',
  );
  @override
  late final GeneratedColumn<bool> isCheckIn = GeneratedColumn<bool>(
    'is_check_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_check_in" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verifyTypeMeta = const VerificationMeta(
    'verifyType',
  );
  @override
  late final GeneratedColumn<String> verifyType = GeneratedColumn<String>(
    'verify_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationNameMeta = const VerificationMeta(
    'locationName',
  );
  @override
  late final GeneratedColumn<String> locationName = GeneratedColumn<String>(
    'location_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMetersMeta = const VerificationMeta(
    'accuracyMeters',
  );
  @override
  late final GeneratedColumn<double> accuracyMeters = GeneratedColumn<double>(
    'accuracy_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isWithinGeofenceMeta = const VerificationMeta(
    'isWithinGeofence',
  );
  @override
  late final GeneratedColumn<bool> isWithinGeofence = GeneratedColumn<bool>(
    'is_within_geofence',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_within_geofence" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    employeeId,
    isCheckIn,
    timestamp,
    verifyType,
    remarks,
    latitude,
    longitude,
    locationName,
    accuracyMeters,
    isWithinGeofence,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'punch_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PunchLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('is_check_in')) {
      context.handle(
        _isCheckInMeta,
        isCheckIn.isAcceptableOrUnknown(data['is_check_in']!, _isCheckInMeta),
      );
    } else if (isInserting) {
      context.missing(_isCheckInMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('verify_type')) {
      context.handle(
        _verifyTypeMeta,
        verifyType.isAcceptableOrUnknown(data['verify_type']!, _verifyTypeMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('location_name')) {
      context.handle(
        _locationNameMeta,
        locationName.isAcceptableOrUnknown(
          data['location_name']!,
          _locationNameMeta,
        ),
      );
    }
    if (data.containsKey('accuracy_meters')) {
      context.handle(
        _accuracyMetersMeta,
        accuracyMeters.isAcceptableOrUnknown(
          data['accuracy_meters']!,
          _accuracyMetersMeta,
        ),
      );
    }
    if (data.containsKey('is_within_geofence')) {
      context.handle(
        _isWithinGeofenceMeta,
        isWithinGeofence.isAcceptableOrUnknown(
          data['is_within_geofence']!,
          _isWithinGeofenceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PunchLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PunchLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_id'],
      )!,
      isCheckIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_check_in'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      verifyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verify_type'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      locationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_name'],
      ),
      accuracyMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_meters'],
      ),
      isWithinGeofence: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_within_geofence'],
      ),
    );
  }

  @override
  $PunchLogsTable createAlias(String alias) {
    return $PunchLogsTable(attachedDatabase, alias);
  }
}

class PunchLog extends DataClass implements Insertable<PunchLog> {
  final int id;
  final String employeeId;
  final bool isCheckIn;
  final DateTime timestamp;
  final String verifyType;
  final String remarks;
  final double? latitude;
  final double? longitude;
  final String? locationName;
  final double? accuracyMeters;
  final bool? isWithinGeofence;
  const PunchLog({
    required this.id,
    required this.employeeId,
    required this.isCheckIn,
    required this.timestamp,
    required this.verifyType,
    required this.remarks,
    this.latitude,
    this.longitude,
    this.locationName,
    this.accuracyMeters,
    this.isWithinGeofence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<String>(employeeId);
    map['is_check_in'] = Variable<bool>(isCheckIn);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['verify_type'] = Variable<String>(verifyType);
    map['remarks'] = Variable<String>(remarks);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || locationName != null) {
      map['location_name'] = Variable<String>(locationName);
    }
    if (!nullToAbsent || accuracyMeters != null) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters);
    }
    if (!nullToAbsent || isWithinGeofence != null) {
      map['is_within_geofence'] = Variable<bool>(isWithinGeofence);
    }
    return map;
  }

  PunchLogsCompanion toCompanion(bool nullToAbsent) {
    return PunchLogsCompanion(
      id: Value(id),
      employeeId: Value(employeeId),
      isCheckIn: Value(isCheckIn),
      timestamp: Value(timestamp),
      verifyType: Value(verifyType),
      remarks: Value(remarks),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      locationName: locationName == null && nullToAbsent
          ? const Value.absent()
          : Value(locationName),
      accuracyMeters: accuracyMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyMeters),
      isWithinGeofence: isWithinGeofence == null && nullToAbsent
          ? const Value.absent()
          : Value(isWithinGeofence),
    );
  }

  factory PunchLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PunchLog(
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<String>(json['employeeId']),
      isCheckIn: serializer.fromJson<bool>(json['isCheckIn']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      verifyType: serializer.fromJson<String>(json['verifyType']),
      remarks: serializer.fromJson<String>(json['remarks']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      locationName: serializer.fromJson<String?>(json['locationName']),
      accuracyMeters: serializer.fromJson<double?>(json['accuracyMeters']),
      isWithinGeofence: serializer.fromJson<bool?>(json['isWithinGeofence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<String>(employeeId),
      'isCheckIn': serializer.toJson<bool>(isCheckIn),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'verifyType': serializer.toJson<String>(verifyType),
      'remarks': serializer.toJson<String>(remarks),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'locationName': serializer.toJson<String?>(locationName),
      'accuracyMeters': serializer.toJson<double?>(accuracyMeters),
      'isWithinGeofence': serializer.toJson<bool?>(isWithinGeofence),
    };
  }

  PunchLog copyWith({
    int? id,
    String? employeeId,
    bool? isCheckIn,
    DateTime? timestamp,
    String? verifyType,
    String? remarks,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> locationName = const Value.absent(),
    Value<double?> accuracyMeters = const Value.absent(),
    Value<bool?> isWithinGeofence = const Value.absent(),
  }) => PunchLog(
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    isCheckIn: isCheckIn ?? this.isCheckIn,
    timestamp: timestamp ?? this.timestamp,
    verifyType: verifyType ?? this.verifyType,
    remarks: remarks ?? this.remarks,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    locationName: locationName.present ? locationName.value : this.locationName,
    accuracyMeters: accuracyMeters.present
        ? accuracyMeters.value
        : this.accuracyMeters,
    isWithinGeofence: isWithinGeofence.present
        ? isWithinGeofence.value
        : this.isWithinGeofence,
  );
  PunchLog copyWithCompanion(PunchLogsCompanion data) {
    return PunchLog(
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      isCheckIn: data.isCheckIn.present ? data.isCheckIn.value : this.isCheckIn,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      verifyType: data.verifyType.present
          ? data.verifyType.value
          : this.verifyType,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      locationName: data.locationName.present
          ? data.locationName.value
          : this.locationName,
      accuracyMeters: data.accuracyMeters.present
          ? data.accuracyMeters.value
          : this.accuracyMeters,
      isWithinGeofence: data.isWithinGeofence.present
          ? data.isWithinGeofence.value
          : this.isWithinGeofence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PunchLog(')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('isCheckIn: $isCheckIn, ')
          ..write('timestamp: $timestamp, ')
          ..write('verifyType: $verifyType, ')
          ..write('remarks: $remarks, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('locationName: $locationName, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('isWithinGeofence: $isWithinGeofence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    employeeId,
    isCheckIn,
    timestamp,
    verifyType,
    remarks,
    latitude,
    longitude,
    locationName,
    accuracyMeters,
    isWithinGeofence,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PunchLog &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.isCheckIn == this.isCheckIn &&
          other.timestamp == this.timestamp &&
          other.verifyType == this.verifyType &&
          other.remarks == this.remarks &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.locationName == this.locationName &&
          other.accuracyMeters == this.accuracyMeters &&
          other.isWithinGeofence == this.isWithinGeofence);
}

class PunchLogsCompanion extends UpdateCompanion<PunchLog> {
  final Value<int> id;
  final Value<String> employeeId;
  final Value<bool> isCheckIn;
  final Value<DateTime> timestamp;
  final Value<String> verifyType;
  final Value<String> remarks;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> locationName;
  final Value<double?> accuracyMeters;
  final Value<bool?> isWithinGeofence;
  const PunchLogsCompanion({
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.isCheckIn = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.verifyType = const Value.absent(),
    this.remarks = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.locationName = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.isWithinGeofence = const Value.absent(),
  });
  PunchLogsCompanion.insert({
    this.id = const Value.absent(),
    required String employeeId,
    required bool isCheckIn,
    required DateTime timestamp,
    this.verifyType = const Value.absent(),
    this.remarks = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.locationName = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.isWithinGeofence = const Value.absent(),
  }) : employeeId = Value(employeeId),
       isCheckIn = Value(isCheckIn),
       timestamp = Value(timestamp);
  static Insertable<PunchLog> custom({
    Expression<int>? id,
    Expression<String>? employeeId,
    Expression<bool>? isCheckIn,
    Expression<DateTime>? timestamp,
    Expression<String>? verifyType,
    Expression<String>? remarks,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? locationName,
    Expression<double>? accuracyMeters,
    Expression<bool>? isWithinGeofence,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (isCheckIn != null) 'is_check_in': isCheckIn,
      if (timestamp != null) 'timestamp': timestamp,
      if (verifyType != null) 'verify_type': verifyType,
      if (remarks != null) 'remarks': remarks,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (locationName != null) 'location_name': locationName,
      if (accuracyMeters != null) 'accuracy_meters': accuracyMeters,
      if (isWithinGeofence != null) 'is_within_geofence': isWithinGeofence,
    });
  }

  PunchLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? employeeId,
    Value<bool>? isCheckIn,
    Value<DateTime>? timestamp,
    Value<String>? verifyType,
    Value<String>? remarks,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? locationName,
    Value<double?>? accuracyMeters,
    Value<bool?>? isWithinGeofence,
  }) {
    return PunchLogsCompanion(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      isCheckIn: isCheckIn ?? this.isCheckIn,
      timestamp: timestamp ?? this.timestamp,
      verifyType: verifyType ?? this.verifyType,
      remarks: remarks ?? this.remarks,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationName: locationName ?? this.locationName,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      isWithinGeofence: isWithinGeofence ?? this.isWithinGeofence,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<String>(employeeId.value);
    }
    if (isCheckIn.present) {
      map['is_check_in'] = Variable<bool>(isCheckIn.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (verifyType.present) {
      map['verify_type'] = Variable<String>(verifyType.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (locationName.present) {
      map['location_name'] = Variable<String>(locationName.value);
    }
    if (accuracyMeters.present) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters.value);
    }
    if (isWithinGeofence.present) {
      map['is_within_geofence'] = Variable<bool>(isWithinGeofence.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PunchLogsCompanion(')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('isCheckIn: $isCheckIn, ')
          ..write('timestamp: $timestamp, ')
          ..write('verifyType: $verifyType, ')
          ..write('remarks: $remarks, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('locationName: $locationName, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('isWithinGeofence: $isWithinGeofence')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionConfigsTable sessionConfigs = $SessionConfigsTable(this);
  late final $StaffProfilesTable staffProfiles = $StaffProfilesTable(this);
  late final $AttendanceEntriesTable attendanceEntries =
      $AttendanceEntriesTable(this);
  late final $SalarySlipsTable salarySlips = $SalarySlipsTable(this);
  late final $AdvanceEntriesTable advanceEntries = $AdvanceEntriesTable(this);
  late final $StaffDocumentsTable staffDocuments = $StaffDocumentsTable(this);
  late final $LeaveRequestsTable leaveRequests = $LeaveRequestsTable(this);
  late final $EnrolledFacesTable enrolledFaces = $EnrolledFacesTable(this);
  late final $PunchLogsTable punchLogs = $PunchLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sessionConfigs,
    staffProfiles,
    attendanceEntries,
    salarySlips,
    advanceEntries,
    staffDocuments,
    leaveRequests,
    enrolledFaces,
    punchLogs,
  ];
}

typedef $$SessionConfigsTableCreateCompanionBuilder =
    SessionConfigsCompanion Function({
      Value<int> id,
      Value<String> serverBaseUrl,
      Value<String> authToken,
      Value<String> businessName,
      Value<String> currencySymbol,
      Value<String> themeMode,
      Value<DateTime?> lastSyncedAt,
    });
typedef $$SessionConfigsTableUpdateCompanionBuilder =
    SessionConfigsCompanion Function({
      Value<int> id,
      Value<String> serverBaseUrl,
      Value<String> authToken,
      Value<String> businessName,
      Value<String> currencySymbol,
      Value<String> themeMode,
      Value<DateTime?> lastSyncedAt,
    });

class $$SessionConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionConfigsTable> {
  $$SessionConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverBaseUrl => $composableBuilder(
    column: $table.serverBaseUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authToken => $composableBuilder(
    column: $table.authToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessName => $composableBuilder(
    column: $table.businessName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionConfigsTable> {
  $$SessionConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverBaseUrl => $composableBuilder(
    column: $table.serverBaseUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authToken => $composableBuilder(
    column: $table.authToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessName => $composableBuilder(
    column: $table.businessName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionConfigsTable> {
  $$SessionConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverBaseUrl => $composableBuilder(
    column: $table.serverBaseUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authToken =>
      $composableBuilder(column: $table.authToken, builder: (column) => column);

  GeneratedColumn<String> get businessName => $composableBuilder(
    column: $table.businessName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$SessionConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionConfigsTable,
          SessionConfig,
          $$SessionConfigsTableFilterComposer,
          $$SessionConfigsTableOrderingComposer,
          $$SessionConfigsTableAnnotationComposer,
          $$SessionConfigsTableCreateCompanionBuilder,
          $$SessionConfigsTableUpdateCompanionBuilder,
          (
            SessionConfig,
            BaseReferences<_$AppDatabase, $SessionConfigsTable, SessionConfig>,
          ),
          SessionConfig,
          PrefetchHooks Function()
        > {
  $$SessionConfigsTableTableManager(
    _$AppDatabase db,
    $SessionConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> serverBaseUrl = const Value.absent(),
                Value<String> authToken = const Value.absent(),
                Value<String> businessName = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => SessionConfigsCompanion(
                id: id,
                serverBaseUrl: serverBaseUrl,
                authToken: authToken,
                businessName: businessName,
                currencySymbol: currencySymbol,
                themeMode: themeMode,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> serverBaseUrl = const Value.absent(),
                Value<String> authToken = const Value.absent(),
                Value<String> businessName = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => SessionConfigsCompanion.insert(
                id: id,
                serverBaseUrl: serverBaseUrl,
                authToken: authToken,
                businessName: businessName,
                currencySymbol: currencySymbol,
                themeMode: themeMode,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionConfigsTable, SessionConfig>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SessionConfigsTable,
                    SessionConfig
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionConfigsTable,
      SessionConfig,
      $$SessionConfigsTableFilterComposer,
      $$SessionConfigsTableOrderingComposer,
      $$SessionConfigsTableAnnotationComposer,
      $$SessionConfigsTableCreateCompanionBuilder,
      $$SessionConfigsTableUpdateCompanionBuilder,
      (
        SessionConfig,
        BaseReferences<_$AppDatabase, $SessionConfigsTable, SessionConfig>,
      ),
      SessionConfig,
      PrefetchHooks Function()
    >;
typedef $$StaffProfilesTableCreateCompanionBuilder =
    StaffProfilesCompanion Function({
      required String id,
      required String employeeId,
      required String name,
      Value<String> phone,
      Value<String> role,
      Value<String> department,
      Value<String> salaryType,
      Value<double> baseSalary,
      Value<double> expectedHoursPerDay,
      Value<String> shiftStart,
      Value<String> shiftEnd,
      Value<bool> isOvertimePayEnabled,
      Value<double?> overtimeRate,
      Value<DateTime?> joiningDate,
      Value<DateTime?> dateOfBirth,
      Value<String> email,
      Value<String> gender,
      Value<String> bloodGroup,
      Value<String> aadhaarNumber,
      Value<String> panNumber,
      Value<String> address,
      Value<String> bankDetails,
      Value<String> emergencyContact,
      Value<bool> isActive,
      Value<int> rowid,
    });
typedef $$StaffProfilesTableUpdateCompanionBuilder =
    StaffProfilesCompanion Function({
      Value<String> id,
      Value<String> employeeId,
      Value<String> name,
      Value<String> phone,
      Value<String> role,
      Value<String> department,
      Value<String> salaryType,
      Value<double> baseSalary,
      Value<double> expectedHoursPerDay,
      Value<String> shiftStart,
      Value<String> shiftEnd,
      Value<bool> isOvertimePayEnabled,
      Value<double?> overtimeRate,
      Value<DateTime?> joiningDate,
      Value<DateTime?> dateOfBirth,
      Value<String> email,
      Value<String> gender,
      Value<String> bloodGroup,
      Value<String> aadhaarNumber,
      Value<String> panNumber,
      Value<String> address,
      Value<String> bankDetails,
      Value<String> emergencyContact,
      Value<bool> isActive,
      Value<int> rowid,
    });

class $$StaffProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $StaffProfilesTable> {
  $$StaffProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expectedHoursPerDay => $composableBuilder(
    column: $table.expectedHoursPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shiftStart => $composableBuilder(
    column: $table.shiftStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shiftEnd => $composableBuilder(
    column: $table.shiftEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOvertimePayEnabled => $composableBuilder(
    column: $table.isOvertimePayEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overtimeRate => $composableBuilder(
    column: $table.overtimeRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aadhaarNumber => $composableBuilder(
    column: $table.aadhaarNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get panNumber => $composableBuilder(
    column: $table.panNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankDetails => $composableBuilder(
    column: $table.bankDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StaffProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffProfilesTable> {
  $$StaffProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expectedHoursPerDay => $composableBuilder(
    column: $table.expectedHoursPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shiftStart => $composableBuilder(
    column: $table.shiftStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shiftEnd => $composableBuilder(
    column: $table.shiftEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOvertimePayEnabled => $composableBuilder(
    column: $table.isOvertimePayEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overtimeRate => $composableBuilder(
    column: $table.overtimeRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aadhaarNumber => $composableBuilder(
    column: $table.aadhaarNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get panNumber => $composableBuilder(
    column: $table.panNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankDetails => $composableBuilder(
    column: $table.bankDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StaffProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffProfilesTable> {
  $$StaffProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salaryType => $composableBuilder(
    column: $table.salaryType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expectedHoursPerDay => $composableBuilder(
    column: $table.expectedHoursPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shiftStart => $composableBuilder(
    column: $table.shiftStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shiftEnd =>
      $composableBuilder(column: $table.shiftEnd, builder: (column) => column);

  GeneratedColumn<bool> get isOvertimePayEnabled => $composableBuilder(
    column: $table.isOvertimePayEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<double> get overtimeRate => $composableBuilder(
    column: $table.overtimeRate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aadhaarNumber => $composableBuilder(
    column: $table.aadhaarNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get panNumber =>
      $composableBuilder(column: $table.panNumber, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get bankDetails => $composableBuilder(
    column: $table.bankDetails,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContact => $composableBuilder(
    column: $table.emergencyContact,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$StaffProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffProfilesTable,
          StaffProfileRow,
          $$StaffProfilesTableFilterComposer,
          $$StaffProfilesTableOrderingComposer,
          $$StaffProfilesTableAnnotationComposer,
          $$StaffProfilesTableCreateCompanionBuilder,
          $$StaffProfilesTableUpdateCompanionBuilder,
          (
            StaffProfileRow,
            BaseReferences<_$AppDatabase, $StaffProfilesTable, StaffProfileRow>,
          ),
          StaffProfileRow,
          PrefetchHooks Function()
        > {
  $$StaffProfilesTableTableManager(_$AppDatabase db, $StaffProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> employeeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> department = const Value.absent(),
                Value<String> salaryType = const Value.absent(),
                Value<double> baseSalary = const Value.absent(),
                Value<double> expectedHoursPerDay = const Value.absent(),
                Value<String> shiftStart = const Value.absent(),
                Value<String> shiftEnd = const Value.absent(),
                Value<bool> isOvertimePayEnabled = const Value.absent(),
                Value<double?> overtimeRate = const Value.absent(),
                Value<DateTime?> joiningDate = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> bloodGroup = const Value.absent(),
                Value<String> aadhaarNumber = const Value.absent(),
                Value<String> panNumber = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> bankDetails = const Value.absent(),
                Value<String> emergencyContact = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffProfilesCompanion(
                id: id,
                employeeId: employeeId,
                name: name,
                phone: phone,
                role: role,
                department: department,
                salaryType: salaryType,
                baseSalary: baseSalary,
                expectedHoursPerDay: expectedHoursPerDay,
                shiftStart: shiftStart,
                shiftEnd: shiftEnd,
                isOvertimePayEnabled: isOvertimePayEnabled,
                overtimeRate: overtimeRate,
                joiningDate: joiningDate,
                dateOfBirth: dateOfBirth,
                email: email,
                gender: gender,
                bloodGroup: bloodGroup,
                aadhaarNumber: aadhaarNumber,
                panNumber: panNumber,
                address: address,
                bankDetails: bankDetails,
                emergencyContact: emergencyContact,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String employeeId,
                required String name,
                Value<String> phone = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> department = const Value.absent(),
                Value<String> salaryType = const Value.absent(),
                Value<double> baseSalary = const Value.absent(),
                Value<double> expectedHoursPerDay = const Value.absent(),
                Value<String> shiftStart = const Value.absent(),
                Value<String> shiftEnd = const Value.absent(),
                Value<bool> isOvertimePayEnabled = const Value.absent(),
                Value<double?> overtimeRate = const Value.absent(),
                Value<DateTime?> joiningDate = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> bloodGroup = const Value.absent(),
                Value<String> aadhaarNumber = const Value.absent(),
                Value<String> panNumber = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> bankDetails = const Value.absent(),
                Value<String> emergencyContact = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffProfilesCompanion.insert(
                id: id,
                employeeId: employeeId,
                name: name,
                phone: phone,
                role: role,
                department: department,
                salaryType: salaryType,
                baseSalary: baseSalary,
                expectedHoursPerDay: expectedHoursPerDay,
                shiftStart: shiftStart,
                shiftEnd: shiftEnd,
                isOvertimePayEnabled: isOvertimePayEnabled,
                overtimeRate: overtimeRate,
                joiningDate: joiningDate,
                dateOfBirth: dateOfBirth,
                email: email,
                gender: gender,
                bloodGroup: bloodGroup,
                aadhaarNumber: aadhaarNumber,
                panNumber: panNumber,
                address: address,
                bankDetails: bankDetails,
                emergencyContact: emergencyContact,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StaffProfilesTable, StaffProfileRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StaffProfilesTable,
                    StaffProfileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StaffProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffProfilesTable,
      StaffProfileRow,
      $$StaffProfilesTableFilterComposer,
      $$StaffProfilesTableOrderingComposer,
      $$StaffProfilesTableAnnotationComposer,
      $$StaffProfilesTableCreateCompanionBuilder,
      $$StaffProfilesTableUpdateCompanionBuilder,
      (
        StaffProfileRow,
        BaseReferences<_$AppDatabase, $StaffProfilesTable, StaffProfileRow>,
      ),
      StaffProfileRow,
      PrefetchHooks Function()
    >;
typedef $$AttendanceEntriesTableCreateCompanionBuilder =
    AttendanceEntriesCompanion Function({
      required String id,
      required DateTime date,
      required String status,
      Value<DateTime?> checkInTime,
      Value<DateTime?> checkOutTime,
      Value<double> overtimeHours,
      Value<String> remarks,
      Value<String> deviceName,
      Value<String> verifyType,
      Value<int> rowid,
    });
typedef $$AttendanceEntriesTableUpdateCompanionBuilder =
    AttendanceEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> status,
      Value<DateTime?> checkInTime,
      Value<DateTime?> checkOutTime,
      Value<double> overtimeHours,
      Value<String> remarks,
      Value<String> deviceName,
      Value<String> verifyType,
      Value<int> rowid,
    });

class $$AttendanceEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceEntriesTable> {
  $$AttendanceEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttendanceEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceEntriesTable> {
  $$AttendanceEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttendanceEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceEntriesTable> {
  $$AttendanceEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => column,
  );

  GeneratedColumn<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => column,
  );
}

class $$AttendanceEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendanceEntriesTable,
          AttendanceEntry,
          $$AttendanceEntriesTableFilterComposer,
          $$AttendanceEntriesTableOrderingComposer,
          $$AttendanceEntriesTableAnnotationComposer,
          $$AttendanceEntriesTableCreateCompanionBuilder,
          $$AttendanceEntriesTableUpdateCompanionBuilder,
          (
            AttendanceEntry,
            BaseReferences<
              _$AppDatabase,
              $AttendanceEntriesTable,
              AttendanceEntry
            >,
          ),
          AttendanceEntry,
          PrefetchHooks Function()
        > {
  $$AttendanceEntriesTableTableManager(
    _$AppDatabase db,
    $AttendanceEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttendanceEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> checkInTime = const Value.absent(),
                Value<DateTime?> checkOutTime = const Value.absent(),
                Value<double> overtimeHours = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<String> deviceName = const Value.absent(),
                Value<String> verifyType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendanceEntriesCompanion(
                id: id,
                date: date,
                status: status,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                overtimeHours: overtimeHours,
                remarks: remarks,
                deviceName: deviceName,
                verifyType: verifyType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String status,
                Value<DateTime?> checkInTime = const Value.absent(),
                Value<DateTime?> checkOutTime = const Value.absent(),
                Value<double> overtimeHours = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<String> deviceName = const Value.absent(),
                Value<String> verifyType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendanceEntriesCompanion.insert(
                id: id,
                date: date,
                status: status,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                overtimeHours: overtimeHours,
                remarks: remarks,
                deviceName: deviceName,
                verifyType: verifyType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttendanceEntriesTable, AttendanceEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AttendanceEntriesTable,
                    AttendanceEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttendanceEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendanceEntriesTable,
      AttendanceEntry,
      $$AttendanceEntriesTableFilterComposer,
      $$AttendanceEntriesTableOrderingComposer,
      $$AttendanceEntriesTableAnnotationComposer,
      $$AttendanceEntriesTableCreateCompanionBuilder,
      $$AttendanceEntriesTableUpdateCompanionBuilder,
      (
        AttendanceEntry,
        BaseReferences<_$AppDatabase, $AttendanceEntriesTable, AttendanceEntry>,
      ),
      AttendanceEntry,
      PrefetchHooks Function()
    >;
typedef $$SalarySlipsTableCreateCompanionBuilder =
    SalarySlipsCompanion Function({
      required String id,
      required int month,
      required int year,
      Value<double> payableDays,
      Value<int> totalDays,
      Value<double> overtimeHours,
      Value<double> baseEarnings,
      Value<double> overtimeEarnings,
      Value<double> bonuses,
      Value<double> advanceDeductions,
      Value<double> otherDeductions,
      Value<double> grossSalary,
      Value<double> netPayable,
      Value<bool> isPaid,
      Value<DateTime?> paidAt,
      Value<String> paymentMode,
      Value<String> referenceNumber,
      Value<int> rowid,
    });
typedef $$SalarySlipsTableUpdateCompanionBuilder =
    SalarySlipsCompanion Function({
      Value<String> id,
      Value<int> month,
      Value<int> year,
      Value<double> payableDays,
      Value<int> totalDays,
      Value<double> overtimeHours,
      Value<double> baseEarnings,
      Value<double> overtimeEarnings,
      Value<double> bonuses,
      Value<double> advanceDeductions,
      Value<double> otherDeductions,
      Value<double> grossSalary,
      Value<double> netPayable,
      Value<bool> isPaid,
      Value<DateTime?> paidAt,
      Value<String> paymentMode,
      Value<String> referenceNumber,
      Value<int> rowid,
    });

class $$SalarySlipsTableFilterComposer
    extends Composer<_$AppDatabase, $SalarySlipsTable> {
  $$SalarySlipsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get payableDays => $composableBuilder(
    column: $table.payableDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalDays => $composableBuilder(
    column: $table.totalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseEarnings => $composableBuilder(
    column: $table.baseEarnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overtimeEarnings => $composableBuilder(
    column: $table.overtimeEarnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bonuses => $composableBuilder(
    column: $table.bonuses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get advanceDeductions => $composableBuilder(
    column: $table.advanceDeductions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get otherDeductions => $composableBuilder(
    column: $table.otherDeductions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grossSalary => $composableBuilder(
    column: $table.grossSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalarySlipsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalarySlipsTable> {
  $$SalarySlipsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get payableDays => $composableBuilder(
    column: $table.payableDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalDays => $composableBuilder(
    column: $table.totalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseEarnings => $composableBuilder(
    column: $table.baseEarnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overtimeEarnings => $composableBuilder(
    column: $table.overtimeEarnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bonuses => $composableBuilder(
    column: $table.bonuses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get advanceDeductions => $composableBuilder(
    column: $table.advanceDeductions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get otherDeductions => $composableBuilder(
    column: $table.otherDeductions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grossSalary => $composableBuilder(
    column: $table.grossSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalarySlipsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalarySlipsTable> {
  $$SalarySlipsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<double> get payableDays => $composableBuilder(
    column: $table.payableDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalDays =>
      $composableBuilder(column: $table.totalDays, builder: (column) => column);

  GeneratedColumn<double> get overtimeHours => $composableBuilder(
    column: $table.overtimeHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baseEarnings => $composableBuilder(
    column: $table.baseEarnings,
    builder: (column) => column,
  );

  GeneratedColumn<double> get overtimeEarnings => $composableBuilder(
    column: $table.overtimeEarnings,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bonuses =>
      $composableBuilder(column: $table.bonuses, builder: (column) => column);

  GeneratedColumn<double> get advanceDeductions => $composableBuilder(
    column: $table.advanceDeductions,
    builder: (column) => column,
  );

  GeneratedColumn<double> get otherDeductions => $composableBuilder(
    column: $table.otherDeductions,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grossSalary => $composableBuilder(
    column: $table.grossSalary,
    builder: (column) => column,
  );

  GeneratedColumn<double> get netPayable => $composableBuilder(
    column: $table.netPayable,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPaid =>
      $composableBuilder(column: $table.isPaid, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => column,
  );
}

class $$SalarySlipsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalarySlipsTable,
          SalarySlip,
          $$SalarySlipsTableFilterComposer,
          $$SalarySlipsTableOrderingComposer,
          $$SalarySlipsTableAnnotationComposer,
          $$SalarySlipsTableCreateCompanionBuilder,
          $$SalarySlipsTableUpdateCompanionBuilder,
          (
            SalarySlip,
            BaseReferences<_$AppDatabase, $SalarySlipsTable, SalarySlip>,
          ),
          SalarySlip,
          PrefetchHooks Function()
        > {
  $$SalarySlipsTableTableManager(_$AppDatabase db, $SalarySlipsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalarySlipsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalarySlipsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalarySlipsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<double> payableDays = const Value.absent(),
                Value<int> totalDays = const Value.absent(),
                Value<double> overtimeHours = const Value.absent(),
                Value<double> baseEarnings = const Value.absent(),
                Value<double> overtimeEarnings = const Value.absent(),
                Value<double> bonuses = const Value.absent(),
                Value<double> advanceDeductions = const Value.absent(),
                Value<double> otherDeductions = const Value.absent(),
                Value<double> grossSalary = const Value.absent(),
                Value<double> netPayable = const Value.absent(),
                Value<bool> isPaid = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String> referenceNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalarySlipsCompanion(
                id: id,
                month: month,
                year: year,
                payableDays: payableDays,
                totalDays: totalDays,
                overtimeHours: overtimeHours,
                baseEarnings: baseEarnings,
                overtimeEarnings: overtimeEarnings,
                bonuses: bonuses,
                advanceDeductions: advanceDeductions,
                otherDeductions: otherDeductions,
                grossSalary: grossSalary,
                netPayable: netPayable,
                isPaid: isPaid,
                paidAt: paidAt,
                paymentMode: paymentMode,
                referenceNumber: referenceNumber,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int month,
                required int year,
                Value<double> payableDays = const Value.absent(),
                Value<int> totalDays = const Value.absent(),
                Value<double> overtimeHours = const Value.absent(),
                Value<double> baseEarnings = const Value.absent(),
                Value<double> overtimeEarnings = const Value.absent(),
                Value<double> bonuses = const Value.absent(),
                Value<double> advanceDeductions = const Value.absent(),
                Value<double> otherDeductions = const Value.absent(),
                Value<double> grossSalary = const Value.absent(),
                Value<double> netPayable = const Value.absent(),
                Value<bool> isPaid = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String> referenceNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalarySlipsCompanion.insert(
                id: id,
                month: month,
                year: year,
                payableDays: payableDays,
                totalDays: totalDays,
                overtimeHours: overtimeHours,
                baseEarnings: baseEarnings,
                overtimeEarnings: overtimeEarnings,
                bonuses: bonuses,
                advanceDeductions: advanceDeductions,
                otherDeductions: otherDeductions,
                grossSalary: grossSalary,
                netPayable: netPayable,
                isPaid: isPaid,
                paidAt: paidAt,
                paymentMode: paymentMode,
                referenceNumber: referenceNumber,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalarySlipsTable, SalarySlip>(table),
                  BaseReferences<_$AppDatabase, $SalarySlipsTable, SalarySlip>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalarySlipsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalarySlipsTable,
      SalarySlip,
      $$SalarySlipsTableFilterComposer,
      $$SalarySlipsTableOrderingComposer,
      $$SalarySlipsTableAnnotationComposer,
      $$SalarySlipsTableCreateCompanionBuilder,
      $$SalarySlipsTableUpdateCompanionBuilder,
      (
        SalarySlip,
        BaseReferences<_$AppDatabase, $SalarySlipsTable, SalarySlip>,
      ),
      SalarySlip,
      PrefetchHooks Function()
    >;
typedef $$AdvanceEntriesTableCreateCompanionBuilder =
    AdvanceEntriesCompanion Function({
      required String id,
      required DateTime date,
      required String type,
      required double amount,
      Value<String> paymentMode,
      Value<String> remarks,
      Value<int> rowid,
    });
typedef $$AdvanceEntriesTableUpdateCompanionBuilder =
    AdvanceEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> type,
      Value<double> amount,
      Value<String> paymentMode,
      Value<String> remarks,
      Value<int> rowid,
    });

class $$AdvanceEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AdvanceEntriesTable> {
  $$AdvanceEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AdvanceEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AdvanceEntriesTable> {
  $$AdvanceEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdvanceEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AdvanceEntriesTable> {
  $$AdvanceEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);
}

class $$AdvanceEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdvanceEntriesTable,
          AdvanceEntry,
          $$AdvanceEntriesTableFilterComposer,
          $$AdvanceEntriesTableOrderingComposer,
          $$AdvanceEntriesTableAnnotationComposer,
          $$AdvanceEntriesTableCreateCompanionBuilder,
          $$AdvanceEntriesTableUpdateCompanionBuilder,
          (
            AdvanceEntry,
            BaseReferences<_$AppDatabase, $AdvanceEntriesTable, AdvanceEntry>,
          ),
          AdvanceEntry,
          PrefetchHooks Function()
        > {
  $$AdvanceEntriesTableTableManager(
    _$AppDatabase db,
    $AdvanceEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdvanceEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdvanceEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdvanceEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdvanceEntriesCompanion(
                id: id,
                date: date,
                type: type,
                amount: amount,
                paymentMode: paymentMode,
                remarks: remarks,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String type,
                required double amount,
                Value<String> paymentMode = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdvanceEntriesCompanion.insert(
                id: id,
                date: date,
                type: type,
                amount: amount,
                paymentMode: paymentMode,
                remarks: remarks,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AdvanceEntriesTable, AdvanceEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AdvanceEntriesTable,
                    AdvanceEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdvanceEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdvanceEntriesTable,
      AdvanceEntry,
      $$AdvanceEntriesTableFilterComposer,
      $$AdvanceEntriesTableOrderingComposer,
      $$AdvanceEntriesTableAnnotationComposer,
      $$AdvanceEntriesTableCreateCompanionBuilder,
      $$AdvanceEntriesTableUpdateCompanionBuilder,
      (
        AdvanceEntry,
        BaseReferences<_$AppDatabase, $AdvanceEntriesTable, AdvanceEntry>,
      ),
      AdvanceEntry,
      PrefetchHooks Function()
    >;
typedef $$StaffDocumentsTableCreateCompanionBuilder =
    StaffDocumentsCompanion Function({
      required String id,
      required String title,
      required String documentType,
      required String fileName,
      Value<String> fileUrl,
      Value<int> fileSizeBytes,
      Value<DateTime?> uploadedAt,
      Value<String> notes,
      Value<int> rowid,
    });
typedef $$StaffDocumentsTableUpdateCompanionBuilder =
    StaffDocumentsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> documentType,
      Value<String> fileName,
      Value<String> fileUrl,
      Value<int> fileSizeBytes,
      Value<DateTime?> uploadedAt,
      Value<String> notes,
      Value<int> rowid,
    });

class $$StaffDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $StaffDocumentsTable> {
  $$StaffDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileUrl => $composableBuilder(
    column: $table.fileUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StaffDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffDocumentsTable> {
  $$StaffDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileUrl => $composableBuilder(
    column: $table.fileUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StaffDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffDocumentsTable> {
  $$StaffDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get fileUrl =>
      $composableBuilder(column: $table.fileUrl, builder: (column) => column);

  GeneratedColumn<int> get fileSizeBytes => $composableBuilder(
    column: $table.fileSizeBytes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$StaffDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffDocumentsTable,
          StaffDocumentRow,
          $$StaffDocumentsTableFilterComposer,
          $$StaffDocumentsTableOrderingComposer,
          $$StaffDocumentsTableAnnotationComposer,
          $$StaffDocumentsTableCreateCompanionBuilder,
          $$StaffDocumentsTableUpdateCompanionBuilder,
          (
            StaffDocumentRow,
            BaseReferences<
              _$AppDatabase,
              $StaffDocumentsTable,
              StaffDocumentRow
            >,
          ),
          StaffDocumentRow,
          PrefetchHooks Function()
        > {
  $$StaffDocumentsTableTableManager(
    _$AppDatabase db,
    $StaffDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> documentType = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> fileUrl = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<DateTime?> uploadedAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffDocumentsCompanion(
                id: id,
                title: title,
                documentType: documentType,
                fileName: fileName,
                fileUrl: fileUrl,
                fileSizeBytes: fileSizeBytes,
                uploadedAt: uploadedAt,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String documentType,
                required String fileName,
                Value<String> fileUrl = const Value.absent(),
                Value<int> fileSizeBytes = const Value.absent(),
                Value<DateTime?> uploadedAt = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffDocumentsCompanion.insert(
                id: id,
                title: title,
                documentType: documentType,
                fileName: fileName,
                fileUrl: fileUrl,
                fileSizeBytes: fileSizeBytes,
                uploadedAt: uploadedAt,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StaffDocumentsTable, StaffDocumentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StaffDocumentsTable,
                    StaffDocumentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StaffDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffDocumentsTable,
      StaffDocumentRow,
      $$StaffDocumentsTableFilterComposer,
      $$StaffDocumentsTableOrderingComposer,
      $$StaffDocumentsTableAnnotationComposer,
      $$StaffDocumentsTableCreateCompanionBuilder,
      $$StaffDocumentsTableUpdateCompanionBuilder,
      (
        StaffDocumentRow,
        BaseReferences<_$AppDatabase, $StaffDocumentsTable, StaffDocumentRow>,
      ),
      StaffDocumentRow,
      PrefetchHooks Function()
    >;
typedef $$LeaveRequestsTableCreateCompanionBuilder =
    LeaveRequestsCompanion Function({
      required String id,
      required String leaveType,
      required DateTime fromDate,
      required DateTime toDate,
      required String reason,
      required String status,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$LeaveRequestsTableUpdateCompanionBuilder =
    LeaveRequestsCompanion Function({
      Value<String> id,
      Value<String> leaveType,
      Value<DateTime> fromDate,
      Value<DateTime> toDate,
      Value<String> reason,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LeaveRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $LeaveRequestsTable> {
  $$LeaveRequestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fromDate => $composableBuilder(
    column: $table.fromDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get toDate => $composableBuilder(
    column: $table.toDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LeaveRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $LeaveRequestsTable> {
  $$LeaveRequestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fromDate => $composableBuilder(
    column: $table.fromDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get toDate => $composableBuilder(
    column: $table.toDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LeaveRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LeaveRequestsTable> {
  $$LeaveRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get leaveType =>
      $composableBuilder(column: $table.leaveType, builder: (column) => column);

  GeneratedColumn<DateTime> get fromDate =>
      $composableBuilder(column: $table.fromDate, builder: (column) => column);

  GeneratedColumn<DateTime> get toDate =>
      $composableBuilder(column: $table.toDate, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LeaveRequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LeaveRequestsTable,
          LeaveRequest,
          $$LeaveRequestsTableFilterComposer,
          $$LeaveRequestsTableOrderingComposer,
          $$LeaveRequestsTableAnnotationComposer,
          $$LeaveRequestsTableCreateCompanionBuilder,
          $$LeaveRequestsTableUpdateCompanionBuilder,
          (
            LeaveRequest,
            BaseReferences<_$AppDatabase, $LeaveRequestsTable, LeaveRequest>,
          ),
          LeaveRequest,
          PrefetchHooks Function()
        > {
  $$LeaveRequestsTableTableManager(_$AppDatabase db, $LeaveRequestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LeaveRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LeaveRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LeaveRequestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> leaveType = const Value.absent(),
                Value<DateTime> fromDate = const Value.absent(),
                Value<DateTime> toDate = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LeaveRequestsCompanion(
                id: id,
                leaveType: leaveType,
                fromDate: fromDate,
                toDate: toDate,
                reason: reason,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String leaveType,
                required DateTime fromDate,
                required DateTime toDate,
                required String reason,
                required String status,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LeaveRequestsCompanion.insert(
                id: id,
                leaveType: leaveType,
                fromDate: fromDate,
                toDate: toDate,
                reason: reason,
                status: status,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LeaveRequestsTable, LeaveRequest>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LeaveRequestsTable,
                    LeaveRequest
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LeaveRequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LeaveRequestsTable,
      LeaveRequest,
      $$LeaveRequestsTableFilterComposer,
      $$LeaveRequestsTableOrderingComposer,
      $$LeaveRequestsTableAnnotationComposer,
      $$LeaveRequestsTableCreateCompanionBuilder,
      $$LeaveRequestsTableUpdateCompanionBuilder,
      (
        LeaveRequest,
        BaseReferences<_$AppDatabase, $LeaveRequestsTable, LeaveRequest>,
      ),
      LeaveRequest,
      PrefetchHooks Function()
    >;
typedef $$EnrolledFacesTableCreateCompanionBuilder =
    EnrolledFacesCompanion Function({
      required String employeeId,
      required String signatureJson,
      required DateTime enrolledAt,
      Value<int> rowid,
    });
typedef $$EnrolledFacesTableUpdateCompanionBuilder =
    EnrolledFacesCompanion Function({
      Value<String> employeeId,
      Value<String> signatureJson,
      Value<DateTime> enrolledAt,
      Value<int> rowid,
    });

class $$EnrolledFacesTableFilterComposer
    extends Composer<_$AppDatabase, $EnrolledFacesTable> {
  $$EnrolledFacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureJson => $composableBuilder(
    column: $table.signatureJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EnrolledFacesTableOrderingComposer
    extends Composer<_$AppDatabase, $EnrolledFacesTable> {
  $$EnrolledFacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureJson => $composableBuilder(
    column: $table.signatureJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnrolledFacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EnrolledFacesTable> {
  $$EnrolledFacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signatureJson => $composableBuilder(
    column: $table.signatureJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get enrolledAt => $composableBuilder(
    column: $table.enrolledAt,
    builder: (column) => column,
  );
}

class $$EnrolledFacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EnrolledFacesTable,
          EnrolledFace,
          $$EnrolledFacesTableFilterComposer,
          $$EnrolledFacesTableOrderingComposer,
          $$EnrolledFacesTableAnnotationComposer,
          $$EnrolledFacesTableCreateCompanionBuilder,
          $$EnrolledFacesTableUpdateCompanionBuilder,
          (
            EnrolledFace,
            BaseReferences<_$AppDatabase, $EnrolledFacesTable, EnrolledFace>,
          ),
          EnrolledFace,
          PrefetchHooks Function()
        > {
  $$EnrolledFacesTableTableManager(_$AppDatabase db, $EnrolledFacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnrolledFacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnrolledFacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnrolledFacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> employeeId = const Value.absent(),
                Value<String> signatureJson = const Value.absent(),
                Value<DateTime> enrolledAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EnrolledFacesCompanion(
                employeeId: employeeId,
                signatureJson: signatureJson,
                enrolledAt: enrolledAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String employeeId,
                required String signatureJson,
                required DateTime enrolledAt,
                Value<int> rowid = const Value.absent(),
              }) => EnrolledFacesCompanion.insert(
                employeeId: employeeId,
                signatureJson: signatureJson,
                enrolledAt: enrolledAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EnrolledFacesTable, EnrolledFace>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EnrolledFacesTable,
                    EnrolledFace
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EnrolledFacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EnrolledFacesTable,
      EnrolledFace,
      $$EnrolledFacesTableFilterComposer,
      $$EnrolledFacesTableOrderingComposer,
      $$EnrolledFacesTableAnnotationComposer,
      $$EnrolledFacesTableCreateCompanionBuilder,
      $$EnrolledFacesTableUpdateCompanionBuilder,
      (
        EnrolledFace,
        BaseReferences<_$AppDatabase, $EnrolledFacesTable, EnrolledFace>,
      ),
      EnrolledFace,
      PrefetchHooks Function()
    >;
typedef $$PunchLogsTableCreateCompanionBuilder = PunchLogsCompanion Function({
  Value<int> id,
  required String employeeId,
  required bool isCheckIn,
  required DateTime timestamp,
  Value<String> verifyType,
  Value<String> remarks,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> locationName,
  Value<double?> accuracyMeters,
  Value<bool?> isWithinGeofence,
});
typedef $$PunchLogsTableUpdateCompanionBuilder = PunchLogsCompanion Function({
  Value<int> id,
  Value<String> employeeId,
  Value<bool> isCheckIn,
  Value<DateTime> timestamp,
  Value<String> verifyType,
  Value<String> remarks,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> locationName,
  Value<double?> accuracyMeters,
  Value<bool?> isWithinGeofence,
});

class $$PunchLogsTableFilterComposer
    extends Composer<_$AppDatabase, $PunchLogsTable> {
  $$PunchLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCheckIn => $composableBuilder(
    column: $table.isCheckIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isWithinGeofence => $composableBuilder(
    column: $table.isWithinGeofence,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PunchLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $PunchLogsTable> {
  $$PunchLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCheckIn => $composableBuilder(
    column: $table.isCheckIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isWithinGeofence => $composableBuilder(
    column: $table.isWithinGeofence,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PunchLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PunchLogsTable> {
  $$PunchLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCheckIn =>
      $composableBuilder(column: $table.isCheckIn, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get verifyType => $composableBuilder(
    column: $table.verifyType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isWithinGeofence => $composableBuilder(
    column: $table.isWithinGeofence,
    builder: (column) => column,
  );
}

class $$PunchLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PunchLogsTable,
          PunchLog,
          $$PunchLogsTableFilterComposer,
          $$PunchLogsTableOrderingComposer,
          $$PunchLogsTableAnnotationComposer,
          $$PunchLogsTableCreateCompanionBuilder,
          $$PunchLogsTableUpdateCompanionBuilder,
          (PunchLog, BaseReferences<_$AppDatabase, $PunchLogsTable, PunchLog>),
          PunchLog,
          PrefetchHooks Function()
        > {
  $$PunchLogsTableTableManager(_$AppDatabase db, $PunchLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PunchLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PunchLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PunchLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> employeeId = const Value.absent(),
                Value<bool> isCheckIn = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String> verifyType = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> locationName = const Value.absent(),
                Value<double?> accuracyMeters = const Value.absent(),
                Value<bool?> isWithinGeofence = const Value.absent(),
              }) => PunchLogsCompanion(
                id: id,
                employeeId: employeeId,
                isCheckIn: isCheckIn,
                timestamp: timestamp,
                verifyType: verifyType,
                remarks: remarks,
                latitude: latitude,
                longitude: longitude,
                locationName: locationName,
                accuracyMeters: accuracyMeters,
                isWithinGeofence: isWithinGeofence,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String employeeId,
                required bool isCheckIn,
                required DateTime timestamp,
                Value<String> verifyType = const Value.absent(),
                Value<String> remarks = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> locationName = const Value.absent(),
                Value<double?> accuracyMeters = const Value.absent(),
                Value<bool?> isWithinGeofence = const Value.absent(),
              }) => PunchLogsCompanion.insert(
                id: id,
                employeeId: employeeId,
                isCheckIn: isCheckIn,
                timestamp: timestamp,
                verifyType: verifyType,
                remarks: remarks,
                latitude: latitude,
                longitude: longitude,
                locationName: locationName,
                accuracyMeters: accuracyMeters,
                isWithinGeofence: isWithinGeofence,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PunchLogsTable, PunchLog>(table),
                  BaseReferences<_$AppDatabase, $PunchLogsTable, PunchLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PunchLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PunchLogsTable,
      PunchLog,
      $$PunchLogsTableFilterComposer,
      $$PunchLogsTableOrderingComposer,
      $$PunchLogsTableAnnotationComposer,
      $$PunchLogsTableCreateCompanionBuilder,
      $$PunchLogsTableUpdateCompanionBuilder,
      (PunchLog, BaseReferences<_$AppDatabase, $PunchLogsTable, PunchLog>),
      PunchLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionConfigsTableTableManager get sessionConfigs =>
      $$SessionConfigsTableTableManager(_db, _db.sessionConfigs);
  $$StaffProfilesTableTableManager get staffProfiles =>
      $$StaffProfilesTableTableManager(_db, _db.staffProfiles);
  $$AttendanceEntriesTableTableManager get attendanceEntries =>
      $$AttendanceEntriesTableTableManager(_db, _db.attendanceEntries);
  $$SalarySlipsTableTableManager get salarySlips =>
      $$SalarySlipsTableTableManager(_db, _db.salarySlips);
  $$AdvanceEntriesTableTableManager get advanceEntries =>
      $$AdvanceEntriesTableTableManager(_db, _db.advanceEntries);
  $$StaffDocumentsTableTableManager get staffDocuments =>
      $$StaffDocumentsTableTableManager(_db, _db.staffDocuments);
  $$LeaveRequestsTableTableManager get leaveRequests =>
      $$LeaveRequestsTableTableManager(_db, _db.leaveRequests);
  $$EnrolledFacesTableTableManager get enrolledFaces =>
      $$EnrolledFacesTableTableManager(_db, _db.enrolledFaces);
  $$PunchLogsTableTableManager get punchLogs =>
      $$PunchLogsTableTableManager(_db, _db.punchLogs);
}
