import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../core/constants/app_constants.dart';

part 'database.g.dart';

// Tables
class SubjectTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get courseName => text()();
  IntColumn get creditHours => integer()();
  RealColumn get totalMarks => real()();
  RealColumn get obtainedMarks => real()();
  IntColumn get semesterId => integer()();
}

class SemesterTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get gpa => real()();
  IntColumn get totalCreditHours => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

// Database class
@DriftDatabase(tables: [SubjectTable, SemesterTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) {
        return m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // Recreate the subject table with new schema
          // Drop the old table
          await m.drop(subjectTable);
          // Create the new table
          await m.create(subjectTable);
        }
      },
    );
  }

  // CRUD operations for Subjects
  Future<List<SubjectTableData>> getAllSubjects() => select(subjectTable).get();
  Future<List<SubjectTableData>> getSubjectsBySemester(int semesterId) =>
      (select(subjectTable)..where((tbl) => tbl.semesterId.equals(semesterId))).get();
  Future<int> insertSubject(SubjectTableCompanion subject) =>
      into(subjectTable).insert(subject);
  Future<bool> updateSubject(SubjectTableCompanion subject) =>
      update(subjectTable).replace(subject);
  Future<int> deleteSubject(int id) =>
      (delete(subjectTable)..where((tbl) => tbl.id.equals(id))).go();
  Future<int> deleteSubjectsBySemester(int semesterId) =>
      (delete(subjectTable)..where((tbl) => tbl.semesterId.equals(semesterId))).go();

  // CRUD operations for Semesters
  Future<List<SemesterTableData>> getAllSemesters() =>
      (select(semesterTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  Future<SemesterTableData?> getSemester(int id) =>
      (select(semesterTable)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  Future<int> insertSemester(SemesterTableCompanion semester) =>
      into(semesterTable).insert(semester);
  Future<bool> updateSemester(SemesterTableCompanion semester) =>
      update(semesterTable).replace(semester);
  Future<int> deleteSemester(int id) =>
      (delete(semesterTable)..where((tbl) => tbl.id.equals(id))).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.databaseName));
    return NativeDatabase.createInBackground(file);
  });
}