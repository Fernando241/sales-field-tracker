class StrategyModel {
  final int? id;

  final String name;

  final bool isActive;

  final DateTime createdAt;

  final DateTime updatedAt;

  const StrategyModel({
    this.id,
    required this.name,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StrategyModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return StrategyModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      isActive: (map['is_active'] as int) == 1,
      createdAt: DateTime.parse(
        map['created_at'] as String,
      ),
      updatedAt: DateTime.parse(
        map['updated_at'] as String,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  StrategyModel copyWith({
    int? id,
    String? name,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StrategyModel(
      id: id ?? this.id,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}