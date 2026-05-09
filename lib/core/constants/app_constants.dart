import 'package:flutter/material.dart';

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

  // Color Constants
  static const Color primaryColor = Color(0xFF6366F1);
  static const Color secondaryColor = Color(0xFFEC4899);
  static const Color accentColor = Color(0xFF10B981);

  // Grade Colors
  static const Color gradeAColor = Color(0xFF10B981); // Emerald
  static const Color gradeBColor = Color(0xFF3B82F6); // Blue
  static const Color gradeCColor = Color(0xFFF59E0B); // Amber
  static const Color gradeDColor = Color(0xFFF97316); // Orange
  static const Color gradeFColor = Color(0xFFEF4444); // Red

  // Background Colors
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color lightCardBackground = Color(0xFFFFFFFF);
  static const Color darkCardBackground = Color(0xFF1E293B);

  // Get grade color based on grade string
  static Color getGradeColor(String grade) {
    switch (grade) {
      case 'A':
      case 'A-':
        return gradeAColor;
      case 'B+':
      case 'B':
      case 'B-':
        return gradeBColor;
      case 'C+':
      case 'C':
      case 'C-':
        return gradeCColor;
      case 'D':
        return gradeDColor;
      case 'F':
        return gradeFColor;
      default:
        return gradeFColor;
    }
  }

  // Get grade color based on GPA value
  static Color getGradeColorFromGPA(double gpa) {
    if (gpa >= 3.5) return gradeAColor;
    if (gpa >= 3.0) return gradeBColor;
    if (gpa >= 2.5) return gradeCColor;
    if (gpa >= 2.0) return gradeDColor;
    return gradeFColor;
  }

  // Get grade letter based on GPA value
  static String getGradeFromGPA(double gpa) {
    if (gpa >= 3.5) return 'A';
    if (gpa >= 3.0) return 'B';
    if (gpa >= 2.5) return 'C';
    if (gpa >= 2.0) return 'D';
    return 'F';
  }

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