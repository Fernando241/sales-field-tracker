import '../shared/database/database_service.dart';

import '../features/products/data/repositories/product_repository.dart';
import '../features/routes/data/repositories/route_repository.dart';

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
}