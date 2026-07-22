import '../../../../shared/database/database_service.dart';
import '../models/attempt_product_model.dart';

class AttemptProductRepository {
  final DatabaseService databaseService;

  AttemptProductRepository({
    required this.databaseService,
  });

  AttemptProductModel buildProductLine({
    required int salesAttemptId,
    required String productNameSnapshot,
    required double purchasePriceSnapshot,
    required double salePriceSnapshot,
    required int quantity,
    required String createdAt,
  }) {
    if (productNameSnapshot.trim().isEmpty) {
      throw ArgumentError(
        'Product name is required.',
      );
    }

    if (purchasePriceSnapshot < 0) {
      throw ArgumentError(
        'Purchase price cannot be negative.',
      );
    }

    if (salePriceSnapshot < 0) {
      throw ArgumentError(
        'Sale price cannot be negative.',
      );
    }

    if (quantity <= 0) {
      throw ArgumentError(
        'Quantity must be greater than zero.',
      );
    }

    final subtotalSale =
        salePriceSnapshot * quantity;

    final subtotalCost =
        purchasePriceSnapshot * quantity;

    final subtotalProfit =
        subtotalSale - subtotalCost;

    return AttemptProductModel(
      salesAttemptId: salesAttemptId,
      productNameSnapshot:
          productNameSnapshot,
      purchasePriceSnapshot:
          purchasePriceSnapshot,
      salePriceSnapshot:
          salePriceSnapshot,
      quantity: quantity,
      subtotalSale: subtotalSale,
      subtotalCost: subtotalCost,
      subtotalProfit: subtotalProfit,
      createdAt: createdAt,
    );
  }

  Future<int> create(
    AttemptProductModel product,
  ) async {
    final db = await databaseService.database;

    return db.insert(
      'attempt_products',
      product.toMap()..remove('id'),
    );
  }

  Future<List<AttemptProductModel>>
      findByAttempt(
    int salesAttemptId,
  ) async {
    final db = await databaseService.database;

    final result = await db.query(
      'attempt_products',
      where: 'sales_attempt_id = ?',
      whereArgs: [salesAttemptId],
      orderBy: 'id ASC',
    );

    return result
        .map(
          (map) =>
              AttemptProductModel.fromMap(
            map,
          ),
        )
        .toList();
  }

  Future<AttemptProductModel?> findById(
    int id,
  ) async {
    final db = await databaseService.database;

    final result = await db.query(
      'attempt_products',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return AttemptProductModel.fromMap(
      result.first,
    );
  }
}