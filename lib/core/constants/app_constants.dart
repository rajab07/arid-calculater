class AppConstants {
  // App Info
  static const String appName = 'Arid GPA Calculator';
  static const String appVersion = '1.0.0';

  // Grade System (Arid University)
  static const Map<String, double> gradePoints = {
    'A': 4.00,
    'A-': 3.67,
    'B+': 3.33,
    'B': 3.00,
    'B-': 2.67,
    'C+': 2.33,
    'C': 2.00,
    'C-': 1.67,
    'D': 1.00,
    'F': 0.00,
  };

  static const List<String> grades = [
    'A',
    'A-',
    'B+',
    'B',
    'B-',
    'C+',
    'C',
    'C-',
    'D',
    'F',
  ];

  // Grade calculation based on marks (percentage)
  static String calculateGradeFromMarks(double percentage) {
    if (percentage >= 80) return 'A';
    if (percentage >= 75) return 'A-';
    if (percentage >= 70) return 'B+';
    if (percentage >= 65) return 'B';
    if (percentage >= 60) return 'B-';
    if (percentage >= 55) return 'C+';
    if (percentage >= 50) return 'C';
    if (percentage >= 45) return 'C-';
    if (percentage >= 40) return 'D';
    return 'F';
  }

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 12.0;

  // Database
  static const String databaseName = 'gpa_calculator.db';

  // Routes
  static const String splashRoute = '/splash';
  static const String homeRoute = '/home';
  static const String universitySelectionRoute = '/university';
  static const String gpaRoute = '/gpa';
  static const String cgpaRoute = '/cgpa';
  static const String historyRoute = '/history';

  // Strings
  static const String calculateGpa = 'Calculate GPA';
  static const String calculateCgpa = 'Calculate CGPA';
  static const String calculatePercentage = 'Calculate Percentage';
  static const String addSubject = 'Add Subject';
  static const String addSemester = 'Add Semester';
  static const String courseName = 'Course Name';
  static const String creditHours = 'Credit Hours';
  static const String grade = 'Grade';
  static const String gpa = 'GPA';
  static const String cgpa = 'CGPA';
  static const String percentage = 'Percentage';
  static const String totalCreditHours = 'Total Credit Hours';
  static const String semester = 'Semester';
  static const String subjects = 'Subjects';
  static const String history = 'History';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String ok = 'OK';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String noData = 'No data available';
  static const String loading = 'Loading...';
}