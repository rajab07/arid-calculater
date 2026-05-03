class Subject {
  final int? id;
  final String courseName;
  final int creditHours;
  final double totalMarks;
  final double obtainedMarks;
  final int semesterId;

  Subject({
    this.id,
    required this.courseName,
    required this.creditHours,
    required this.totalMarks,
    required this.obtainedMarks,
    required this.semesterId,
  });

  // Calculate grade based on obtained marks
  String get grade {
    final percentage = (obtainedMarks / totalMarks) * 100;
    // Grade calculation logic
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

  // Convert to map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'course_name': courseName,
      'credit_hours': creditHours,
      'total_marks': totalMarks,
      'obtained_marks': obtainedMarks,
      'semester_id': semesterId,
    };
  }

  // Create from map (database)
  factory Subject.fromMap(Map<String, dynamic> map) {
    return Subject(
      id: map['id'],
      courseName: map['course_name'],
      creditHours: map['credit_hours'],
      totalMarks: map['total_marks'],
      obtainedMarks: map['obtained_marks'],
      semesterId: map['semester_id'],
    );
  }

  // Copy with
  Subject copyWith({
    int? id,
    String? courseName,
    int? creditHours,
    double? totalMarks,
    double? obtainedMarks,
    int? semesterId,
  }) {
    return Subject(
      id: id ?? this.id,
      courseName: courseName ?? this.courseName,
      creditHours: creditHours ?? this.creditHours,
      totalMarks: totalMarks ?? this.totalMarks,
      obtainedMarks: obtainedMarks ?? this.obtainedMarks,
      semesterId: semesterId ?? this.semesterId,
    );
  }

  @override
  String toString() {
    return 'Subject(id: $id, courseName: $courseName, creditHours: $creditHours, totalMarks: $totalMarks, obtainedMarks: $obtainedMarks, grade: $grade, semesterId: $semesterId)';
  }
}