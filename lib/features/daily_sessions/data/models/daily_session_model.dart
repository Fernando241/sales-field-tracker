class DailySession {
  final int? id;
  final String sessionDate;
  final double salesGoal;
  final int attemptsGoal;
  final String status;
  final String createdAt;
  final String updatedAt;

  const DailySession({
    this.id,
    required this.sessionDate,
    required this.salesGoal,
    required this.attemptsGoal,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DailySession.fromMap(Map<String, dynamic> map) {
    return DailySession(
      id: map['id'] as int?,
      sessionDate: map['session_date'] as String,
      salesGoal: (map['sales_goal'] as num).toDouble(),
      attemptsGoal: map['attempts_goal'] as int,
      status: map['status'] as String,
      createdAt: map['created_at'] as String,
      updatedAt: map['updated_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_date': sessionDate,
      'sales_goal': salesGoal,
      'attempts_goal': attemptsGoal,
      'status': status,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  DailySession copyWith({
    int? id,
    String? sessionDate,
    double? salesGoal,
    int? attemptsGoal,
    String? status,
    String? createdAt,
    String? updatedAt,
  }) {
    return DailySession(
      id: id ?? this.id,
      sessionDate: sessionDate ?? this.sessionDate,
      salesGoal: salesGoal ?? this.salesGoal,
      attemptsGoal: attemptsGoal ?? this.attemptsGoal,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}