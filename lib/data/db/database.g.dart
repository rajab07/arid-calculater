// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SubjectTableTable extends SubjectTable
    with TableInfo<$SubjectTableTable, SubjectTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _courseNameMeta = const VerificationMeta(
    'courseName',
  );
  @override
  late final GeneratedColumn<String> courseName = GeneratedColumn<String>(
    'course_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditHoursMeta = const VerificationMeta(
    'creditHours',
  );
  @override
  late final GeneratedColumn<int> creditHours = GeneratedColumn<int>(
    'credit_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMarksMeta = const VerificationMeta(
    'totalMarks',
  );
  @override
  late final GeneratedColumn<double> totalMarks = GeneratedColumn<double>(
    'total_marks',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _obtainedMarksMeta = const VerificationMeta(
    'obtainedMarks',
  );
  @override
  late final GeneratedColumn<double> obtainedMarks = GeneratedColumn<double>(
    'obtained_marks',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseName,
    creditHours,
    totalMarks,
    obtainedMarks,
    semesterId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subject_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_name')) {
      context.handle(
        _courseNameMeta,
        courseName.isAcceptableOrUnknown(data['course_name']!, _courseNameMeta),
      );
    } else if (isInserting) {
      context.missing(_courseNameMeta);
    }
    if (data.containsKey('credit_hours')) {
      context.handle(
        _creditHoursMeta,
        creditHours.isAcceptableOrUnknown(
          data['credit_hours']!,
          _creditHoursMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_creditHoursMeta);
    }
    if (data.containsKey('total_marks')) {
      context.handle(
        _totalMarksMeta,
        totalMarks.isAcceptableOrUnknown(data['total_marks']!, _totalMarksMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMarksMeta);
    }
    if (data.containsKey('obtained_marks')) {
      context.handle(
        _obtainedMarksMeta,
        obtainedMarks.isAcceptableOrUnknown(
          data['obtained_marks']!,
          _obtainedMarksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_obtainedMarksMeta);
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      courseName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_name'],
      )!,
      creditHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_hours'],
      )!,
      totalMarks: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_marks'],
      )!,
      obtainedMarks: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}obtained_marks'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semester_id'],
      )!,
    );
  }

  @override
  $SubjectTableTable createAlias(String alias) {
    return $SubjectTableTable(attachedDatabase, alias);
  }
}

class SubjectTableData extends DataClass
    implements Insertable<SubjectTableData> {
  final int id;
  final String courseName;
  final int creditHours;
  final double totalMarks;
  final double obtainedMarks;
  final int semesterId;
  const SubjectTableData({
    required this.id,
    required this.courseName,
    required this.creditHours,
    required this.totalMarks,
    required this.obtainedMarks,
    required this.semesterId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_name'] = Variable<String>(courseName);
    map['credit_hours'] = Variable<int>(creditHours);
    map['total_marks'] = Variable<double>(totalMarks);
    map['obtained_marks'] = Variable<double>(obtainedMarks);
    map['semester_id'] = Variable<int>(semesterId);
    return map;
  }

  SubjectTableCompanion toCompanion(bool nullToAbsent) {
    return SubjectTableCompanion(
      id: Value(id),
      courseName: Value(courseName),
      creditHours: Value(creditHours),
      totalMarks: Value(totalMarks),
      obtainedMarks: Value(obtainedMarks),
      semesterId: Value(semesterId),
    );
  }

  factory SubjectTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectTableData(
      id: serializer.fromJson<int>(json['id']),
      courseName: serializer.fromJson<String>(json['courseName']),
      creditHours: serializer.fromJson<int>(json['creditHours']),
      totalMarks: serializer.fromJson<double>(json['totalMarks']),
      obtainedMarks: serializer.fromJson<double>(json['obtainedMarks']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseName': serializer.toJson<String>(courseName),
      'creditHours': serializer.toJson<int>(creditHours),
      'totalMarks': serializer.toJson<double>(totalMarks),
      'obtainedMarks': serializer.toJson<double>(obtainedMarks),
      'semesterId': serializer.toJson<int>(semesterId),
    };
  }

  SubjectTableData copyWith({
    int? id,
    String? courseName,
    int? creditHours,
    double? totalMarks,
    double? obtainedMarks,
    int? semesterId,
  }) => SubjectTableData(
    id: id ?? this.id,
    courseName: courseName ?? this.courseName,
    creditHours: creditHours ?? this.creditHours,
    totalMarks: totalMarks ?? this.totalMarks,
    obtainedMarks: obtainedMarks ?? this.obtainedMarks,
    semesterId: semesterId ?? this.semesterId,
  );
  SubjectTableData copyWithCompanion(SubjectTableCompanion data) {
    return SubjectTableData(
      id: data.id.present ? data.id.value : this.id,
      courseName: data.courseName.present
          ? data.courseName.value
          : this.courseName,
      creditHours: data.creditHours.present
          ? data.creditHours.value
          : this.creditHours,
      totalMarks: data.totalMarks.present
          ? data.totalMarks.value
          : this.totalMarks,
      obtainedMarks: data.obtainedMarks.present
          ? data.obtainedMarks.value
          : this.obtainedMarks,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubjectTableData(')
          ..write('id: $id, ')
          ..write('courseName: $courseName, ')
          ..write('creditHours: $creditHours, ')
          ..write('totalMarks: $totalMarks, ')
          ..write('obtainedMarks: $obtainedMarks, ')
          ..write('semesterId: $semesterId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    courseName,
    creditHours,
    totalMarks,
    obtainedMarks,
    semesterId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubjectTableData &&
          other.id == this.id &&
          other.courseName == this.courseName &&
          other.creditHours == this.creditHours &&
          other.totalMarks == this.totalMarks &&
          other.obtainedMarks == this.obtainedMarks &&
          other.semesterId == this.semesterId);
}

class SubjectTableCompanion extends UpdateCompanion<SubjectTableData> {
  final Value<int> id;
  final Value<String> courseName;
  final Value<int> creditHours;
  final Value<double> totalMarks;
  final Value<double> obtainedMarks;
  final Value<int> semesterId;
  const SubjectTableCompanion({
    this.id = const Value.absent(),
    this.courseName = const Value.absent(),
    this.creditHours = const Value.absent(),
    this.totalMarks = const Value.absent(),
    this.obtainedMarks = const Value.absent(),
    this.semesterId = const Value.absent(),
  });
  SubjectTableCompanion.insert({
    this.id = const Value.absent(),
    required String courseName,
    required int creditHours,
    required double totalMarks,
    required double obtainedMarks,
    required int semesterId,
  }) : courseName = Value(courseName),
       creditHours = Value(creditHours),
       totalMarks = Value(totalMarks),
       obtainedMarks = Value(obtainedMarks),
       semesterId = Value(semesterId);
  static Insertable<SubjectTableData> custom({
    Expression<int>? id,
    Expression<String>? courseName,
    Expression<int>? creditHours,
    Expression<double>? totalMarks,
    Expression<double>? obtainedMarks,
    Expression<int>? semesterId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseName != null) 'course_name': courseName,
      if (creditHours != null) 'credit_hours': creditHours,
      if (totalMarks != null) 'total_marks': totalMarks,
      if (obtainedMarks != null) 'obtained_marks': obtainedMarks,
      if (semesterId != null) 'semester_id': semesterId,
    });
  }

  SubjectTableCompanion copyWith({
    Value<int>? id,
    Value<String>? courseName,
    Value<int>? creditHours,
    Value<double>? totalMarks,
    Value<double>? obtainedMarks,
    Value<int>? semesterId,
  }) {
    return SubjectTableCompanion(
      id: id ?? this.id,
      courseName: courseName ?? this.courseName,
      creditHours: creditHours ?? this.creditHours,
      totalMarks: totalMarks ?? this.totalMarks,
      obtainedMarks: obtainedMarks ?? this.obtainedMarks,
      semesterId: semesterId ?? this.semesterId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseName.present) {
      map['course_name'] = Variable<String>(courseName.value);
    }
    if (creditHours.present) {
      map['credit_hours'] = Variable<int>(creditHours.value);
    }
    if (totalMarks.present) {
      map['total_marks'] = Variable<double>(totalMarks.value);
    }
    if (obtainedMarks.present) {
      map['obtained_marks'] = Variable<double>(obtainedMarks.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectTableCompanion(')
          ..write('id: $id, ')
          ..write('courseName: $courseName, ')
          ..write('creditHours: $creditHours, ')
          ..write('totalMarks: $totalMarks, ')
          ..write('obtainedMarks: $obtainedMarks, ')
          ..write('semesterId: $semesterId')
          ..write(')'))
        .toString();
  }
}

class $SemesterTableTable extends SemesterTable
    with TableInfo<$SemesterTableTable, SemesterTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemesterTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gpaMeta = const VerificationMeta('gpa');
  @override
  late final GeneratedColumn<double> gpa = GeneratedColumn<double>(
    'gpa',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCreditHoursMeta = const VerificationMeta(
    'totalCreditHours',
  );
  @override
  late final GeneratedColumn<int> totalCreditHours = GeneratedColumn<int>(
    'total_credit_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    name,
    gpa,
    totalCreditHours,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semester_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SemesterTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('gpa')) {
      context.handle(
        _gpaMeta,
        gpa.isAcceptableOrUnknown(data['gpa']!, _gpaMeta),
      );
    } else if (isInserting) {
      context.missing(_gpaMeta);
    }
    if (data.containsKey('total_credit_hours')) {
      context.handle(
        _totalCreditHoursMeta,
        totalCreditHours.isAcceptableOrUnknown(
          data['total_credit_hours']!,
          _totalCreditHoursMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalCreditHoursMeta);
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
  SemesterTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SemesterTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      gpa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gpa'],
      )!,
      totalCreditHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_credit_hours'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SemesterTableTable createAlias(String alias) {
    return $SemesterTableTable(attachedDatabase, alias);
  }
}

class SemesterTableData extends DataClass
    implements Insertable<SemesterTableData> {
  final int id;
  final String name;
  final double gpa;
  final int totalCreditHours;
  final DateTime createdAt;
  const SemesterTableData({
    required this.id,
    required this.name,
    required this.gpa,
    required this.totalCreditHours,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['gpa'] = Variable<double>(gpa);
    map['total_credit_hours'] = Variable<int>(totalCreditHours);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SemesterTableCompanion toCompanion(bool nullToAbsent) {
    return SemesterTableCompanion(
      id: Value(id),
      name: Value(name),
      gpa: Value(gpa),
      totalCreditHours: Value(totalCreditHours),
      createdAt: Value(createdAt),
    );
  }

  factory SemesterTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SemesterTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      gpa: serializer.fromJson<double>(json['gpa']),
      totalCreditHours: serializer.fromJson<int>(json['totalCreditHours']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'gpa': serializer.toJson<double>(gpa),
      'totalCreditHours': serializer.toJson<int>(totalCreditHours),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SemesterTableData copyWith({
    int? id,
    String? name,
    double? gpa,
    int? totalCreditHours,
    DateTime? createdAt,
  }) => SemesterTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    gpa: gpa ?? this.gpa,
    totalCreditHours: totalCreditHours ?? this.totalCreditHours,
    createdAt: createdAt ?? this.createdAt,
  );
  SemesterTableData copyWithCompanion(SemesterTableCompanion data) {
    return SemesterTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      gpa: data.gpa.present ? data.gpa.value : this.gpa,
      totalCreditHours: data.totalCreditHours.present
          ? data.totalCreditHours.value
          : this.totalCreditHours,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SemesterTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('gpa: $gpa, ')
          ..write('totalCreditHours: $totalCreditHours, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, gpa, totalCreditHours, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SemesterTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.gpa == this.gpa &&
          other.totalCreditHours == this.totalCreditHours &&
          other.createdAt == this.createdAt);
}

class SemesterTableCompanion extends UpdateCompanion<SemesterTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> gpa;
  final Value<int> totalCreditHours;
  final Value<DateTime> createdAt;
  const SemesterTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.gpa = const Value.absent(),
    this.totalCreditHours = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SemesterTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double gpa,
    required int totalCreditHours,
    required DateTime createdAt,
  }) : name = Value(name),
       gpa = Value(gpa),
       totalCreditHours = Value(totalCreditHours),
       createdAt = Value(createdAt);
  static Insertable<SemesterTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? gpa,
    Expression<int>? totalCreditHours,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (gpa != null) 'gpa': gpa,
      if (totalCreditHours != null) 'total_credit_hours': totalCreditHours,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SemesterTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? gpa,
    Value<int>? totalCreditHours,
    Value<DateTime>? createdAt,
  }) {
    return SemesterTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      gpa: gpa ?? this.gpa,
      totalCreditHours: totalCreditHours ?? this.totalCreditHours,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (gpa.present) {
      map['gpa'] = Variable<double>(gpa.value);
    }
    if (totalCreditHours.present) {
      map['total_credit_hours'] = Variable<int>(totalCreditHours.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemesterTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('gpa: $gpa, ')
          ..write('totalCreditHours: $totalCreditHours, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SubjectTableTable subjectTable = $SubjectTableTable(this);
  late final $SemesterTableTable semesterTable = $SemesterTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    subjectTable,
    semesterTable,
  ];
}

typedef $$SubjectTableTableCreateCompanionBuilder =
    SubjectTableCompanion Function({
      Value<int> id,
      required String courseName,
      required int creditHours,
      required double totalMarks,
      required double obtainedMarks,
      required int semesterId,
    });
typedef $$SubjectTableTableUpdateCompanionBuilder =
    SubjectTableCompanion Function({
      Value<int> id,
      Value<String> courseName,
      Value<int> creditHours,
      Value<double> totalMarks,
      Value<double> obtainedMarks,
      Value<int> semesterId,
    });

class $$SubjectTableTableFilterComposer
    extends Composer<_$AppDatabase, $SubjectTableTable> {
  $$SubjectTableTableFilterComposer({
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

  ColumnFilters<String> get courseName => $composableBuilder(
    column: $table.courseName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalMarks => $composableBuilder(
    column: $table.totalMarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubjectTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SubjectTableTable> {
  $$SubjectTableTableOrderingComposer({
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

  ColumnOrderings<String> get courseName => $composableBuilder(
    column: $table.courseName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalMarks => $composableBuilder(
    column: $table.totalMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubjectTableTable> {
  $$SubjectTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get courseName => $composableBuilder(
    column: $table.courseName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditHours => $composableBuilder(
    column: $table.creditHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalMarks => $composableBuilder(
    column: $table.totalMarks,
    builder: (column) => column,
  );

  GeneratedColumn<double> get obtainedMarks => $composableBuilder(
    column: $table.obtainedMarks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );
}

class $$SubjectTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubjectTableTable,
          SubjectTableData,
          $$SubjectTableTableFilterComposer,
          $$SubjectTableTableOrderingComposer,
          $$SubjectTableTableAnnotationComposer,
          $$SubjectTableTableCreateCompanionBuilder,
          $$SubjectTableTableUpdateCompanionBuilder,
          (
            SubjectTableData,
            BaseReferences<_$AppDatabase, $SubjectTableTable, SubjectTableData>,
          ),
          SubjectTableData,
          PrefetchHooks Function()
        > {
  $$SubjectTableTableTableManager(_$AppDatabase db, $SubjectTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubjectTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubjectTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> courseName = const Value.absent(),
                Value<int> creditHours = const Value.absent(),
                Value<double> totalMarks = const Value.absent(),
                Value<double> obtainedMarks = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
              }) => SubjectTableCompanion(
                id: id,
                courseName: courseName,
                creditHours: creditHours,
                totalMarks: totalMarks,
                obtainedMarks: obtainedMarks,
                semesterId: semesterId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String courseName,
                required int creditHours,
                required double totalMarks,
                required double obtainedMarks,
                required int semesterId,
              }) => SubjectTableCompanion.insert(
                id: id,
                courseName: courseName,
                creditHours: creditHours,
                totalMarks: totalMarks,
                obtainedMarks: obtainedMarks,
                semesterId: semesterId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubjectTableTable,
      SubjectTableData,
      $$SubjectTableTableFilterComposer,
      $$SubjectTableTableOrderingComposer,
      $$SubjectTableTableAnnotationComposer,
      $$SubjectTableTableCreateCompanionBuilder,
      $$SubjectTableTableUpdateCompanionBuilder,
      (
        SubjectTableData,
        BaseReferences<_$AppDatabase, $SubjectTableTable, SubjectTableData>,
      ),
      SubjectTableData,
      PrefetchHooks Function()
    >;
typedef $$SemesterTableTableCreateCompanionBuilder =
    SemesterTableCompanion Function({
      Value<int> id,
      required String name,
      required double gpa,
      required int totalCreditHours,
      required DateTime createdAt,
    });
typedef $$SemesterTableTableUpdateCompanionBuilder =
    SemesterTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> gpa,
      Value<int> totalCreditHours,
      Value<DateTime> createdAt,
    });

class $$SemesterTableTableFilterComposer
    extends Composer<_$AppDatabase, $SemesterTableTable> {
  $$SemesterTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gpa => $composableBuilder(
    column: $table.gpa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCreditHours => $composableBuilder(
    column: $table.totalCreditHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SemesterTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SemesterTableTable> {
  $$SemesterTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gpa => $composableBuilder(
    column: $table.gpa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCreditHours => $composableBuilder(
    column: $table.totalCreditHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SemesterTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SemesterTableTable> {
  $$SemesterTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get gpa =>
      $composableBuilder(column: $table.gpa, builder: (column) => column);

  GeneratedColumn<int> get totalCreditHours => $composableBuilder(
    column: $table.totalCreditHours,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SemesterTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SemesterTableTable,
          SemesterTableData,
          $$SemesterTableTableFilterComposer,
          $$SemesterTableTableOrderingComposer,
          $$SemesterTableTableAnnotationComposer,
          $$SemesterTableTableCreateCompanionBuilder,
          $$SemesterTableTableUpdateCompanionBuilder,
          (
            SemesterTableData,
            BaseReferences<
              _$AppDatabase,
              $SemesterTableTable,
              SemesterTableData
            >,
          ),
          SemesterTableData,
          PrefetchHooks Function()
        > {
  $$SemesterTableTableTableManager(_$AppDatabase db, $SemesterTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SemesterTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SemesterTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SemesterTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> gpa = const Value.absent(),
                Value<int> totalCreditHours = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SemesterTableCompanion(
                id: id,
                name: name,
                gpa: gpa,
                totalCreditHours: totalCreditHours,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double gpa,
                required int totalCreditHours,
                required DateTime createdAt,
              }) => SemesterTableCompanion.insert(
                id: id,
                name: name,
                gpa: gpa,
                totalCreditHours: totalCreditHours,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SemesterTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SemesterTableTable,
      SemesterTableData,
      $$SemesterTableTableFilterComposer,
      $$SemesterTableTableOrderingComposer,
      $$SemesterTableTableAnnotationComposer,
      $$SemesterTableTableCreateCompanionBuilder,
      $$SemesterTableTableUpdateCompanionBuilder,
      (
        SemesterTableData,
        BaseReferences<_$AppDatabase, $SemesterTableTable, SemesterTableData>,
      ),
      SemesterTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SubjectTableTableTableManager get subjectTable =>
      $$SubjectTableTableTableManager(_db, _db.subjectTable);
  $$SemesterTableTableTableManager get semesterTable =>
      $$SemesterTableTableTableManager(_db, _db.semesterTable);
}
