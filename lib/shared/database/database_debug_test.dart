import '../../features/products/data/models/product_model.dart';
import '../../features/products/data/repositories/product_repository.dart';

import '../../features/routes/data/models/route_model.dart';
import '../../features/routes/data/repositories/route_repository.dart';

import '../../features/strategies/data/models/strategy_model.dart';
import '../../features/strategies/data/repositories/strategy_repository.dart';

import 'database_service.dart';

Future<void> runDatabaseDebugTest() async {
  final databaseService = DatabaseService.instance;

  final productRepository = ProductRepository(
    databaseService,
  );

  final routeRepository = RouteRepository(
    databaseService,
  );

  final strategyRepository = StrategyRepository(
    databaseService,
  );

  try {
    print('');
    print('========== PRODUCTS TEST ==========');

    final productId = await productRepository.create(
      ProductModel(
        name: 'Producto Test',
        currentPurchasePrice: 10000,
        currentSalePrice: 15000,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    print('CREATE PRODUCT OK -> id: $productId');

    final products = await productRepository.findAll();

    print('READ PRODUCT OK -> total: ${products.length}');

    final product = await productRepository.findById(
      productId,
    );

    print(
      'FIND PRODUCT OK -> ${product?.name}',
    );

    if (product != null) {
      await productRepository.update(
        product.copyWith(
          currentSalePrice: 20000,
          updatedAt: DateTime.now(),
        ),
      );

      print('UPDATE PRODUCT OK');
    }

    await productRepository.delete(
      productId,
    );

    print('DELETE PRODUCT OK');

    print('');
    print('========== ROUTES TEST ==========');

    final routeId = await routeRepository.create(
      RouteModel(
        name: 'Ruta Test',
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    print('CREATE ROUTE OK -> id: $routeId');

    final routes = await routeRepository.findAll();

    print('READ ROUTE OK -> total: ${routes.length}');

    final route = await routeRepository.findById(
      routeId,
    );

    print(
      'FIND ROUTE OK -> ${route?.name}',
    );

    if (route != null) {
      await routeRepository.update(
        route.copyWith(
          name: 'Ruta Test Editada',
          updatedAt: DateTime.now(),
        ),
      );

      print('UPDATE ROUTE OK');
    }

    await routeRepository.delete(
      routeId,
    );

    print('DELETE ROUTE OK');

    print('');
    print('========== STRATEGIES TEST ==========');

    final strategyId =
        await strategyRepository.create(
      StrategyModel(
        name: 'Estrategia Test',
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    print(
      'CREATE STRATEGY OK -> id: $strategyId',
    );

    final strategies =
        await strategyRepository.findAll();

    print(
      'READ STRATEGY OK -> total: ${strategies.length}',
    );

    final strategy =
        await strategyRepository.findById(
      strategyId,
    );

    print(
      'FIND STRATEGY OK -> ${strategy?.name}',
    );

    if (strategy != null) {
      await strategyRepository.update(
        strategy.copyWith(
          name: 'Estrategia Editada',
          updatedAt: DateTime.now(),
        ),
      );

      print('UPDATE STRATEGY OK');
    }

    await strategyRepository.delete(
      strategyId,
    );

    print('DELETE STRATEGY OK');

    print('');
    print(
      '========== ALL TESTS PASSED =========='
    );
  } catch (error) {
    print('');
    print(
      '========== TEST FAILED =========='
    );
    print(error);
  }
}