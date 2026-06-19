import '../../../../shared/database/database_service.dart';
import '../models/daily_session_model.dart';

class DailySessionRepository {
  final DatabaseService databaseService;

  DailySessionRepository({
    required this.databaseService,
  });

  Future<int> create(DailySession session) async {
    final db = await databaseService.database;

    final existingDateSession =
        await getByDate(
      session.sessionDate,
    );

    if (existingDateSession != null) {
      throw Exception(
        'Ya existe una jornada para esta fecha.',
      );
    }

    if (session.status == 'open') {
      final openSession =
          await getOpenSession();

      if (openSession != null) {
        throw Exception(
          'Ya existe una jornada abierta.',
        );
      }
    }

    return db.insert(
      'daily_sessions',
      session.toMap()..remove('id'),
    );
  }

  Future<List<DailySession>> getAll() async {
    final db = await databaseService.database;

    final result = await db.query(
      'daily_sessions',
      orderBy: 'session_date DESC',
    );

    return result
        .map((map) => DailySession.fromMap(map))
        .toList();
  }

  Future<DailySession?> getById(int id) async {
    final db = await databaseService.database;

    final result = await db.query(
      'daily_sessions',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return DailySession.fromMap(
      result.first,
    );
  }

  Future<DailySession?> getByDate(
    String sessionDate,
  ) async {
    final db = await databaseService.database;

    final result = await db.query(
      'daily_sessions',
      where: 'session_date = ?',
      whereArgs: [sessionDate],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return DailySession.fromMap(
      result.first,
    );
  }

  Future<DailySession?> getOpenSession()
      async {
    final db = await databaseService.database;

    final result = await db.query(
      'daily_sessions',
      where: 'status = ?',
      whereArgs: ['open'],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return DailySession.fromMap(
      result.first,
    );
  }

  Future<int> update(
    DailySession session,
  ) async {
    final db = await databaseService.database;

    final currentSession =
        await getById(session.id!);

    if (currentSession == null) {
      throw Exception(
        'La jornada no existe.',
      );
    }

    if (currentSession.status ==
        'closed') {
      throw Exception(
        'No se puede modificar una jornada cerrada.',
      );
    }

    final existingDateSession =
        await getByDate(
      session.sessionDate,
    );

    if (existingDateSession != null &&
        existingDateSession.id != session.id) {
      throw Exception(
        'Ya existe una jornada para esta fecha.',
      );
    }

    return db.update(
      'daily_sessions',
      session.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [session.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await databaseService.database;

    final session =
        await getById(id);

    if (session == null) {
      throw Exception(
        'La jornada no existe.',
      );
    }

    if (session.status == 'closed') {
      throw Exception(
        'No se puede eliminar una jornada cerrada.',
      );
    }

    return db.delete(
      'daily_sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> changeStatus({
    required int sessionId,
    required String status,
  }) async {
    final db = await databaseService.database;

    return db.update(
      'daily_sessions',
      {
        'status': status,
        'updated_at':
            DateTime.now()
                .toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [sessionId],
    );
  }
}