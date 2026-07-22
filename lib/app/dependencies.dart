import '../shared/database/database_service.dart';

import '../features/products/data/repositories/product_repository.dart';
import '../features/routes/data/repositories/route_repository.dart';
import '../features/strategies/data/repositories/strategy_repository.dart';
import '../features/daily_sessions/data/repositories/daily_session_repository.dart';

import '../features/sales_attempts/data/repositories/sales_attempt_repository.dart';
import '../features/sales_attempts/data/repositories/attempt_product_repository.dart';
import '../features/sales_attempts/data/services/sales_attempt_transaction_service.dart';

class AppDependencies {
  AppDependencies._();

  static final ProductRepository productRepository =
      ProductRepository(DatabaseService.instance);

  static final RouteRepository routeRepository =
      RouteRepository(DatabaseService.instance);

  static final StrategyRepository strategyRepository =
      StrategyRepository(DatabaseService.instance);

  static final DailySessionRepository dailySessionRepository =
      DailySessionRepository(
        databaseService: DatabaseService.instance,
      );

  static final SalesAttemptRepository salesAttemptRepository =
      SalesAttemptRepository(
        databaseService: DatabaseService.instance,
      );

  static final AttemptProductRepository
      attemptProductRepository =
      AttemptProductRepository(
        databaseService: DatabaseService.instance,
      );

  static final SalesAttemptTransactionService
      salesAttemptTransactionService =
      SalesAttemptTransactionService(
        salesAttemptRepository:
            salesAttemptRepository,
        attemptProductRepository:
            attemptProductRepository,
        productRepository:
            productRepository,
      );
}