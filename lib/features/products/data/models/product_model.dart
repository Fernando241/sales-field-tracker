class ProductModel {
  final int? id;

  final String name;

  final int currentPurchasePrice;

  final int currentSalePrice;

  final bool isActive;

  final DateTime createdAt;

  final DateTime updatedAt;

  const ProductModel({
    this.id,
    required this.name,
    required this.currentPurchasePrice,
    required this.currentSalePrice,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      currentPurchasePrice: map['current_purchase_price'] as int,
      currentSalePrice: map['current_sale_price'] as int,
      isActive: (map['is_active'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'current_purchase_price': currentPurchasePrice,
      'current_sale_price': currentSalePrice,
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    int? currentPurchasePrice,
    int? currentSalePrice,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      currentPurchasePrice:
          currentPurchasePrice ?? this.currentPurchasePrice,
      currentSalePrice:
          currentSalePrice ?? this.currentSalePrice,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}