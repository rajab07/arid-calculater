class Semester {
  final int? id;
  final String name;
  final double gpa;
  final int totalCreditHours;
  final DateTime createdAt;

  Semester({
    this.id,
    required this.name,
    required this.gpa,
    required this.totalCreditHours,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert to map for database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'gpa': gpa,
      'total_credit_hours': totalCreditHours,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Create from map (database)
  factory Semester.fromMap(Map<String, dynamic> map) {
    return Semester(
      id: map['id'],
      name: map['name'],
      gpa: map['gpa'],
      totalCreditHours: map['total_credit_hours'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  // Copy with
  Semester copyWith({
    int? id,
    String? name,
    double? gpa,
    int? totalCreditHours,
    DateTime? createdAt,
  }) {
    return Semester(
      id: id ?? this.id,
      name: name ?? this.name,
      gpa: gpa ?? this.gpa,
      totalCreditHours: totalCreditHours ?? this.totalCreditHours,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Semester(id: $id, name: $name, gpa: $gpa, totalCreditHours: $totalCreditHours, createdAt: $createdAt)';
  }
}