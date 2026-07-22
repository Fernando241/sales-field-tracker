import '../../../../shared/database/database_service.dart';

import '../models/attempt_product_model.dart';
import '../models/sales_attempt_detail_model.dart';
import '../models/sales_attempt_list_item_model.dart';
import '../models/sales_attempt_model.dart';

class SalesAttemptRepository {
  final DatabaseService databaseService;

  SalesAttemptRepository({
    required this.databaseService,
  });

  Future<int> create(
    SalesAttemptModel attempt,
  ) async {
    final db =
        await databaseService.database;

    final sessionResult = await db.query(
      'daily_sessions',
      where: 'id = ?',
      whereArgs: [
        attempt.dailySessionId,
      ],
      limit: 1,
    );

    if (sessionResult.isEmpty) {
      throw Exception(
        'La jornada seleccionada no existe.',
      );
    }

    final sessionStatus =
        sessionResult.first['status']
            as String;

    if (sessionStatus == 'closed') {
      throw Exception(
        'No se pueden registrar intentos en una jornada cerrada.',
      );
    }

    return db.insert(
      'sales_attempts',
      attempt.toMap()..remove('id'),
    );
  }

  Future<List<SalesAttemptModel>>
      findAll() async {
    final db =
        await databaseService.database;

    final result = await db.query(
      'sales_attempts',
      orderBy:
          'attempt_datetime DESC',
    );

    return result
        .map(
          (map) =>
              SalesAttemptModel.fromMap(
            map,
          ),
        )
        .toList();
  }

  Future<SalesAttemptModel?> findById(
    int id,
  ) async {
    final db =
        await databaseService.database;

    final result = await db.query(
      'sales_attempts',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return SalesAttemptModel.fromMap(
      result.first,
    );
  }

  Future<List<SalesAttemptModel>>
      findBySession(
    int dailySessionId,
  ) async {
    final db =
        await databaseService.database;

    final result = await db.query(
      'sales_attempts',
      where:
          'daily_session_id = ?',
      whereArgs: [
        dailySessionId,
      ],
      orderBy:
          'attempt_datetime DESC',
    );

    return result
        .map(
          (map) =>
              SalesAttemptModel.fromMap(
            map,
          ),
        )
        .toList();
  }

  Future<SalesAttemptDetailModel?>
      findDetailById(
    int id,
  ) async {
    final db =
        await databaseService.database;


    final attemptResult =
        await db.query(
      'sales_attempts',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );


    if (attemptResult.isEmpty) {
      return null;
    }


    final attempt =
        SalesAttemptModel.fromMap(
      attemptResult.first,
    );

    final routeResult =
        await db.query(
      'routes',
      where: 'id = ?',
      whereArgs: [
        attempt.routeId,
      ],
      limit: 1,
    );

    final strategyResult =
        await db.query(
      'strategies',
      where: 'id = ?',
      whereArgs: [
        attempt.strategyId,
      ],
      limit: 1,
    );

    final routeName = routeResult.isNotEmpty
        ? routeResult.first['name'] as String
        : 'Ruta desconocida';

    final strategyName = strategyResult.isNotEmpty
        ? strategyResult.first['name'] as String
        : 'Estrategia desconocida';


    final productsResult =
        await db.query(
      'attempt_products',
      where:
          'sales_attempt_id = ?',
      whereArgs: [
        id,
      ],
      orderBy:
          'id ASC',
    );


    final products =
        productsResult
            .map(
              (map) =>
                  AttemptProductModel
                      .fromMap(
                map,
              ),
            )
            .toList();


    return SalesAttemptDetailModel(
      attempt: attempt,
      products: products,
      routeName: routeName,
      strategyName: strategyName,
    );
  }


  Future<List<SalesAttemptListItemModel>>
      findListItemsBySession(
    int dailySessionId,
  ) async {
    final db =
        await databaseService.database;

    final result = await db.rawQuery(
      '''
      SELECT
        sales_attempts.id,
        sales_attempts.attempt_datetime,
        sales_attempts.result,
        sales_attempts.total_sale_amount,
        routes.name AS route_name,
        strategies.name AS strategy_name

      FROM sales_attempts

      INNER JOIN routes
        ON routes.id =
        sales_attempts.route_id

      INNER JOIN strategies
        ON strategies.id =
        sales_attempts.strategy_id

      WHERE sales_attempts.daily_session_id = ?

      ORDER BY sales_attempts.attempt_datetime DESC
      ''',
      [
        dailySessionId,
      ],
    );

    return result
        .map(
          (map) =>
              SalesAttemptListItemModel(
            id: map['id'] as int,
            attemptDateTime:
                DateTime.parse(
              map['attempt_datetime']
                  as String,
            ),
            result:
              map['result'] == 'sale'
                  ? SalesAttemptResult.sale
                  : SalesAttemptResult.noSale,
            routeName:
                map['route_name']
                    as String,
            strategyName:
                map['strategy_name']
                    as String,
            totalSaleAmount:
                (map['total_sale_amount']
                        as num)
                    .toDouble(),
          ),
        )
        .toList();
  }


  Future<int> updateTotals({
    required int salesAttemptId,
    required double totalSaleAmount,
    required double totalCostAmount,
    required double totalProfitAmount,
  }) async {
    final db =
        await databaseService.database;

    final attempt =
        await findById(
      salesAttemptId,
    );

    if (attempt == null) {
      throw Exception(
        'El intento comercial no existe.',
      );
    }

    return db.update(
      'sales_attempts',
      {
        'total_sale_amount':
            totalSaleAmount,
        'total_cost_amount':
            totalCostAmount,
        'total_profit_amount':
            totalProfitAmount,
      },
      where: 'id = ?',
      whereArgs: [
        salesAttemptId,
      ],
    );
  }
}