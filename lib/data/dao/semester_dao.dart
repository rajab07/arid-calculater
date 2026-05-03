import 'package:drift/drift.dart';
import '../db/database.dart';
import '../models/semester.dart' as model;

class SemesterDao {
  final AppDatabase db;

  SemesterDao(this.db);

  Future<List<model.Semester>> getAllSemesters() async {
    final semesterRows = await db.getAllSemesters();
    return semesterRows.map((row) => model.Semester(
      id: row.id,
      name: row.name,
      gpa: row.gpa,
      totalCreditHours: row.totalCreditHours,
      createdAt: row.createdAt,
    )).toList();
  }

  Future<model.Semester?> getSemester(int id) async {
    final semesterRow = await db.getSemester(id);
    return semesterRow != null ? model.Semester(
      id: semesterRow.id,
      name: semesterRow.name,
      gpa: semesterRow.gpa,
      totalCreditHours: semesterRow.totalCreditHours,
      createdAt: semesterRow.createdAt,
    ) : null;
  }

  Future<int> insertSemester(model.Semester semester) async {
    final companion = SemesterTableCompanion(
      name: Value(semester.name),
      gpa: Value(semester.gpa),
      totalCreditHours: Value(semester.totalCreditHours),
      createdAt: Value(semester.createdAt),
    );
    return await db.insertSemester(companion);
  }

  Future<bool> updateSemester(model.Semester semester) async {
    if (semester.id == null) return false;
    final companion = SemesterTableCompanion(
      id: Value(semester.id!),
      name: Value(semester.name),
      gpa: Value(semester.gpa),
      totalCreditHours: Value(semester.totalCreditHours),
      createdAt: Value(semester.createdAt),
    );
    return await db.updateSemester(companion);
  }

  Future<int> deleteSemester(int id) async {
    return await db.deleteSemester(id);
  }
}