import 'package:drift/drift.dart';
import '../db/database.dart';
import '../models/subject.dart' as model;

class SubjectDao {
  final AppDatabase db;

  SubjectDao(this.db);

  Future<List<model.Subject>> getAllSubjects() async {
    final subjectRows = await db.getAllSubjects();
    return subjectRows.map((row) => model.Subject(
      id: row.id,
      courseName: row.courseName,
      creditHours: row.creditHours,
      totalMarks: row.totalMarks,
      obtainedMarks: row.obtainedMarks,
      semesterId: row.semesterId,
    )).toList();
  }

  Future<List<model.Subject>> getSubjectsBySemester(int semesterId) async {
    final subjectRows = await db.getSubjectsBySemester(semesterId);
    return subjectRows.map((row) => model.Subject(
      id: row.id,
      courseName: row.courseName,
      creditHours: row.creditHours,
      totalMarks: row.totalMarks,
      obtainedMarks: row.obtainedMarks,
      semesterId: row.semesterId,
    )).toList();
  }

  Future<int> insertSubject(model.Subject subject) async {
    final companion = SubjectTableCompanion(
      courseName: Value(subject.courseName),
      creditHours: Value(subject.creditHours),
      totalMarks: Value(subject.totalMarks),
      obtainedMarks: Value(subject.obtainedMarks),
      semesterId: Value(subject.semesterId),
    );
    return await db.insertSubject(companion);
  }

  Future<bool> updateSubject(model.Subject subject) async {
    if (subject.id == null) return false;
    final companion = SubjectTableCompanion(
      id: Value(subject.id!),
      courseName: Value(subject.courseName),
      creditHours: Value(subject.creditHours),
      totalMarks: Value(subject.totalMarks),
      obtainedMarks: Value(subject.obtainedMarks),
      semesterId: Value(subject.semesterId),
    );
    return await db.updateSubject(companion);
  }

  Future<int> deleteSubject(int id) async {
    return await db.deleteSubject(id);
  }

  Future<int> deleteSubjectsBySemester(int semesterId) async {
    return await db.deleteSubjectsBySemester(semesterId);
  }
}