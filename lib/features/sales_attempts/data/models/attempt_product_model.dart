class AttemptProductModel {
  final int? id;

  final int salesAttemptId;

  final String productNameSnapshot;

  final double purchasePriceSnapshot;

  final double salePriceSnapshot;

  final int quantity;

  final double subtotalSale;

  final double subtotalCost;

  final double subtotalProfit;

  final String createdAt;

  const AttemptProductModel({
    this.id,
    required this.salesAttemptId,
    required this.productNameSnapshot,
    required this.purchasePriceSnapshot,
    required this.salePriceSnapshot,
    required this.quantity,
    required this.subtotalSale,
    required this.subtotalCost,
    required this.subtotalProfit,
    required this.createdAt,
  });

  factory AttemptProductModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return AttemptProductModel(
      id: map['id'] as int?,
      salesAttemptId:
          map['sales_attempt_id'] as int,
      productNameSnapshot:
          map['product_name_snapshot']
              as String,
      purchasePriceSnapshot:
          (map['purchase_price_snapshot']
                  as num)
              .toDouble(),
      salePriceSnapshot:
          (map['sale_price_snapshot']
                  as num)
              .toDouble(),
      quantity: map['quantity'] as int,
      subtotalSale:
          (map['subtotal_sale'] as num)
              .toDouble(),
      subtotalCost:
          (map['subtotal_cost'] as num)
              .toDouble(),
      subtotalProfit:
          (map['subtotal_profit'] as num)
              .toDouble(),
      createdAt:
          map['created_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sales_attempt_id':
          salesAttemptId,
      'product_name_snapshot':
          productNameSnapshot,
      'purchase_price_snapshot':
          purchasePriceSnapshot,
      'sale_price_snapshot':
          salePriceSnapshot,
      'quantity': quantity,
      'subtotal_sale': subtotalSale,
      'subtotal_cost': subtotalCost,
      'subtotal_profit':
          subtotalProfit,
      'created_at': createdAt,
    };
  }

  AttemptProductModel copyWith({
    int? id,
    int? salesAttemptId,
    String? productNameSnapshot,
    double? purchasePriceSnapshot,
    double? salePriceSnapshot,
    int? quantity,
    double? subtotalSale,
    double? subtotalCost,
    double? subtotalProfit,
    String? createdAt,
  }) {
    return AttemptProductModel(
      id: id ?? this.id,
      salesAttemptId:
          salesAttemptId ??
          this.salesAttemptId,
      productNameSnapshot:
          productNameSnapshot ??
          this.productNameSnapshot,
      purchasePriceSnapshot:
          purchasePriceSnapshot ??
          this.purchasePriceSnapshot,
      salePriceSnapshot:
          salePriceSnapshot ??
          this.salePriceSnapshot,
      quantity:
          quantity ?? this.quantity,
      subtotalSale:
          subtotalSale ??
          this.subtotalSale,
      subtotalCost:
          subtotalCost ??
          this.subtotalCost,
      subtotalProfit:
          subtotalProfit ??
          this.subtotalProfit,
      createdAt:
          createdAt ?? this.createdAt,
    );
  }
}