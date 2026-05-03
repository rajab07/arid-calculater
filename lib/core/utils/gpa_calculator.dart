import '../constants/app_constants.dart';

class GpaCalculator {
  /// Calculate GPA for a semester
  /// GPA = Σ(GradePoints × CreditHours) / Σ(CreditHours)
  static double calculateGPA(List<Map<String, dynamic>> subjects) {
    if (subjects.isEmpty) return 0.0;

    double totalGradePoints = 0.0;
    int totalCreditHours = 0;

    for (var subject in subjects) {
      final grade = subject['grade'] as String;
      final creditHours = subject['creditHours'] as int;
      final gradePoint = AppConstants.gradePoints[grade] ?? 0.0;

      totalGradePoints += gradePoint * creditHours;
      totalCreditHours += creditHours;
    }

    return totalCreditHours > 0 ? totalGradePoints / totalCreditHours : 0.0;
  }

  /// Calculate CGPA from multiple semesters
  /// CGPA = Σ(All GradePoints × CH) / Total CH
  static double calculateCGPA(List<List<Map<String, dynamic>>> semesters) {
    if (semesters.isEmpty) return 0.0;

    double totalGradePoints = 0.0;
    int totalCreditHours = 0;

    for (var semester in semesters) {
      for (var subject in semester) {
        final grade = subject['grade'] as String;
        final creditHours = subject['creditHours'] as int;
        final gradePoint = AppConstants.gradePoints[grade] ?? 0.0;

        totalGradePoints += gradePoint * creditHours;
        totalCreditHours += creditHours;
      }
    }

    return totalCreditHours > 0 ? totalGradePoints / totalCreditHours : 0.0;
  }

  /// Convert CGPA to Percentage (Arid Logic)
  /// Percentage = CGPA × 25
  static double cgpaToPercentage(double cgpa) {
    return cgpa * 25.0;
  }

  /// Validate subject data
  static bool isValidSubject(String courseName, int creditHours, String grade) {
    return courseName.trim().isNotEmpty &&
           creditHours > 0 &&
           AppConstants.grades.contains(grade);
  }
}