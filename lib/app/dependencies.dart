import '../shared/database/database_service.dart';

import '../features/products/data/repositories/product_repository.dart';
import '../features/routes/data/repositories/route_repository.dart';
import '../features/strategies/data/repositories/strategy_repository.dart';
import '../features/daily_sessions/data/repositories/daily_session_repository.dart';

class AppDependencies {
  AppDependencies._();

  static final ProductRepository productRepository =
      ProductRepository(
    DatabaseService.instance,
  );

  static final RouteRepository routeRepository =
      RouteRepository(
    DatabaseService.instance,
  );

  static final StrategyRepository strategyRepository =
      StrategyRepository(
    DatabaseService.instance,
  );

  static final DailySessionRepository dailySessionRepository =
      DailySessionRepository(
    databaseService: DatabaseService.instance,
  );
}