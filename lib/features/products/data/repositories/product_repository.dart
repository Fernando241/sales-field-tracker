import 'package:sqflite/sqflite.dart';

import '../../../../shared/database/database_service.dart';
import '../models/product_model.dart';

class ProductRepository {
  final DatabaseService databaseService;

  ProductRepository(this.databaseService);

  Future<int> create(ProductModel product) async {
    if (product.name.trim().isEmpty) {
      throw ArgumentError('Product name is required');
    }

    if (product.currentPurchasePrice < 0) {
      throw ArgumentError(
        'Current purchase price cannot be negative',
      );
    }

    if (product.currentSalePrice < 0) {
      throw ArgumentError(
        'Current sale price cannot be negative',
      );
    }

    final db = await databaseService.database;

    return db.insert(
      'products',
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<ProductModel>> findAll() async {
    final db = await databaseService.database;

    final result = await db.query(
      'products',
      where: 'is_active = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );

    return result
        .map(ProductModel.fromMap)
        .toList();
  }

 

  Future<ProductModel?> findById(int id) async {
    final db = await databaseService.database;

    final result = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return ProductModel.fromMap(
      result.first,
    );
  }

  Future<int> update(ProductModel product) async {
    if (product.name.trim().isEmpty) {
      throw ArgumentError('Product name is required');
    }

    if (product.currentPurchasePrice < 0) {
      throw ArgumentError(
        'Current purchase price cannot be negative',
      );
    }

    if (product.currentSalePrice < 0) {
      throw ArgumentError(
        'Current sale price cannot be negative',
      );
    }

    final db = await databaseService.database;

    return db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await databaseService.database;

    return db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}