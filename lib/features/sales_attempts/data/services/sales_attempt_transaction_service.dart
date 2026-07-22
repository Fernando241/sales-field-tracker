import '../../../products/data/models/product_model.dart';
import '../../../products/data/repositories/product_repository.dart';

import '../models/sale_item_input.dart';
import '../models/sales_attempt_model.dart';

import '../repositories/attempt_product_repository.dart';
import '../repositories/sales_attempt_repository.dart';

class SalesAttemptTransactionService {
  final SalesAttemptRepository salesAttemptRepository;

  final AttemptProductRepository attemptProductRepository;

  final ProductRepository productRepository;

  SalesAttemptTransactionService({
    required this.salesAttemptRepository,
    required this.attemptProductRepository,
    required this.productRepository,
  });

  Future<int> registerSale({
    required int dailySessionId,
    required DateTime attemptDateTime,
    required int routeId,
    required int strategyId,
    required List<SaleItemInput> items,
  }) async {
    if (items.isEmpty) {
      throw Exception(
        'Debe agregar al menos un producto.',
      );
    }

    final attempt = SalesAttemptModel(
      dailySessionId: dailySessionId,
      attemptDatetime:
          attemptDateTime.toIso8601String(),
      routeId: routeId,
      strategyId: strategyId,
      result: SalesAttemptResult.sale,
      totalSaleAmount: 0,
      totalCostAmount: 0,
      totalProfitAmount: 0,
      createdAt:
          DateTime.now().toIso8601String(),
    );

    final salesAttemptId =
        await salesAttemptRepository.create(
      attempt,
    );

    double totalSale = 0;

    double totalCost = 0;

    double totalProfit = 0;

    for (final item in items) {
      final ProductModel? product =
          await productRepository.findById(
        item.productId,
      );

      if (product == null) {
        throw Exception(
          'Producto no encontrado.',
        );
      }

      final line =
          attemptProductRepository.buildProductLine(
        salesAttemptId: salesAttemptId,
        productNameSnapshot:
            product.name,
        purchasePriceSnapshot:
            product.currentPurchasePrice
                .toDouble(),
        salePriceSnapshot:
            product.currentSalePrice
                .toDouble(),
        quantity: item.quantity,
        createdAt:
            DateTime.now()
                .toIso8601String(),
      );

      await attemptProductRepository
          .create(line);

      totalSale += line.subtotalSale;

      totalCost += line.subtotalCost;

      totalProfit += line.subtotalProfit;
    }

    await salesAttemptRepository
        .updateTotals(
      salesAttemptId: salesAttemptId,
      totalSaleAmount: totalSale,
      totalCostAmount: totalCost,
      totalProfitAmount: totalProfit,
    );

    return salesAttemptId;
  }

  Future<int> registerNoSale({
    required int dailySessionId,
    required DateTime attemptDateTime,
    required int routeId,
    required int strategyId,
  }) async {
    final attempt = SalesAttemptModel(
      dailySessionId: dailySessionId,
      attemptDatetime:
          attemptDateTime.toIso8601String(),
      routeId: routeId,
      strategyId: strategyId,
      result: SalesAttemptResult.noSale,
      totalSaleAmount: 0,
      totalCostAmount: 0,
      totalProfitAmount: 0,
      createdAt:
          DateTime.now().toIso8601String(),
    );

    return salesAttemptRepository.create(
      attempt,
    );
  }
}