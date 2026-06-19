import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/daily_session_model.dart';
import 'daily_session_detail_page.dart';
import 'daily_session_form_page.dart';

class DailySessionsPage extends StatefulWidget {
  const DailySessionsPage({super.key});

  @override
  State<DailySessionsPage> createState() =>
      _DailySessionsPageState();
}

class _DailySessionsPageState
    extends State<DailySessionsPage> {
  List<DailySession> _sessions = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSessions();
  }

  Future<void> _loadSessions() async {
    setState(() {
      _isLoading = true;
    });

    final sessions =
        await AppDependencies
            .dailySessionRepository
            .getAll();

    if (!mounted) return;

    setState(() {
      _sessions = sessions;
      _isLoading = false;
    });
  }

  Future<void> _createSession() async {
    final result =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const DailySessionFormPage(),
      ),
    );

    if (result == true) {
      await _loadSessions();
    }
  }

  Future<void> _openSession(
    DailySession session,
  ) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DailySessionDetailPage(
          session: session,
        ),
      ),
    );

    await _loadSessions();
  }

  String _statusLabel(String status) {
    switch (status) {
      case 'open':
        return 'Abierta';

      case 'closed':
        return 'Cerrada';

      default:
        return status;
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'open':
        return Colors.green;

      case 'closed':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        'No hay jornadas registradas.',
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      itemCount: _sessions.length,
      itemBuilder: (_, index) {
        final session = _sessions[index];

        return Card(
          margin:
              const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          child: ListTile(
            onTap: () =>
                _openSession(session),
            title: Text(
              session.sessionDate,
            ),
            subtitle: Text(
              'Objetivo de ventas: \$${session.salesGoal.toStringAsFixed(0)}\n'
              'Objetivo de intentos: ${session.attemptsGoal}',
            ),
            trailing: Chip(
              label: Text(
                _statusLabel(
                  session.status,
                ),
              ),
              backgroundColor:
                  _statusColor(
                session.status,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jornadas',
        ),
      ),
      body: _isLoading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : _sessions.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh:
                      _loadSessions,
                  child: _buildList(),
                ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: _createSession,
        tooltip: 'Nueva Jornada',
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}