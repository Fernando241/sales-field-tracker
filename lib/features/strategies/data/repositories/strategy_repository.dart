import 'package:sqflite/sqflite.dart';

import '../../../../shared/database/database_service.dart';
import '../models/strategy_model.dart';

class StrategyRepository {
  final DatabaseService databaseService;

  StrategyRepository(this.databaseService);

  Future<int> create(
    StrategyModel strategy,
  ) async {
    if (strategy.name.trim().isEmpty) {
      throw ArgumentError(
        'Strategy name is required',
      );
    }

    final db = await databaseService.database;

    return db.insert(
      'strategies',
      strategy.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<StrategyModel>> findAll() async {
    final db = await databaseService.database;

    final result = await db.query(
      'strategies',
      where: 'is_active = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );

    return result
        .map(StrategyModel.fromMap)
        .toList();
  }

  Future<StrategyModel?> findById(
    int id,
  ) async {
    final db = await databaseService.database;

    final result = await db.query(
      'strategies',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return StrategyModel.fromMap(
      result.first,
    );
  }

  Future<int> update(
    StrategyModel strategy,
  ) async {
    if (strategy.name.trim().isEmpty) {
      throw ArgumentError(
        'Strategy name is required',
      );
    }

    final db = await databaseService.database;

    return db.update(
      'strategies',
      strategy.toMap(),
      where: 'id = ?',
      whereArgs: [strategy.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await databaseService.database;

    return db.delete(
      'strategies',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}