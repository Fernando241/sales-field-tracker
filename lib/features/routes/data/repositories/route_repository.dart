import 'package:sqflite/sqflite.dart';

import '../../../../shared/database/database_service.dart';
import '../models/route_model.dart';

class RouteRepository {
  final DatabaseService databaseService;

  RouteRepository(this.databaseService);

  Future<int> create(RouteModel route) async {
    if (route.name.trim().isEmpty) {
      throw ArgumentError(
        'Route name is required',
      );
    }

    final db = await databaseService.database;

    return db.insert(
      'routes',
      route.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<RouteModel>> findAll() async {
    final db = await databaseService.database;

    final result = await db.query(
      'routes',
      where: 'is_active = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );

    return result
        .map(RouteModel.fromMap)
        .toList();
  }

  Future<RouteModel?> findById(int id) async {
    final db = await databaseService.database;

    final result = await db.query(
      'routes',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return RouteModel.fromMap(
      result.first,
    );
  }

  Future<int> update(RouteModel route) async {
    if (route.name.trim().isEmpty) {
      throw ArgumentError(
        'Route name is required',
      );
    }

    final db = await databaseService.database;

    return db.update(
      'routes',
      route.toMap(),
      where: 'id = ?',
      whereArgs: [route.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await databaseService.database;

    return db.delete(
      'routes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}