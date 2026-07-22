import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/daily_session_model.dart';
import 'daily_session_form_page.dart';
import '../../../sales_attempts/presentation/pages/sales_attempts_page.dart';

class DailySessionDetailPage extends StatefulWidget {
  final DailySession session;

  const DailySessionDetailPage({
    super.key,
    required this.session,
  });

  @override
  State<DailySessionDetailPage> createState() =>
      _DailySessionDetailPageState();
}

class _DailySessionDetailPageState
    extends State<DailySessionDetailPage> {
  late DailySession _session;

  @override
  void initState() {
    super.initState();

    _session = widget.session;
  }

  bool get _isOpen =>
      _session.status == 'open';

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

  Future<void> _reloadSession() async {
    final refreshedSession =
        await AppDependencies
            .dailySessionRepository
            .getById(
          _session.id!,
        );

    if (refreshedSession == null) {
      return;
    }

    if (!mounted) return;

    setState(() {
      _session = refreshedSession;
    });
  }

  Future<void> _editSession() async {
    if (!_isOpen) {
      return;
    }

    final result =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DailySessionFormPage(
          session: _session,
        ),
      ),
    );

    if (result == true) {
      await _reloadSession();
    }
  }

  Future<void> _registerSaleAttempt() async {
    if (!_isOpen) {
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SalesAttemptsPage(
          session: _session,
        ),
      ),
    );

    if (!mounted) return;

    await _reloadSession();
  }

  Future<void> _closeSession() async {
    final confirmed =
        await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          '¿Quieres cerrar la jornada?',
        ),
        content: const Text(
          'Una vez cerrada:\n\n'
          '• No podrás editarla.\n'
          '• No podrás eliminarla.\n'
          '• No podrás registrar nuevos intentos de venta.\n'
          '• No podrás registrar nuevos gastos.\n\n'
          'Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                false,
              );
            },
            child: const Text(
              'Cancelar',
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(
                context,
                true,
              );
            },
            child: const Text(
              'Cerrar Jornada',
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) {
      return;
    }

    await AppDependencies
        .dailySessionRepository
        .changeStatus(
      sessionId: _session.id!,
      status: 'closed',
    );

    await _reloadSession();

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Jornada cerrada con éxito!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalle de Jornada',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          16,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      _session.sessionDate,
                      style:
                          const TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Chip(
                      label: Text(
                        _statusLabel(
                          _session.status,
                        ),
                      ),
                      backgroundColor:
                          _statusColor(
                        _session.status,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Objetivo de Ventas: \$${_session.salesGoal.toStringAsFixed(0)}',
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Objetivo de Intentos: ${_session.attemptsGoal}',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.edit,
                  color: _isOpen
                      ? null
                      : Colors.grey,
                ),
                title: const Text(
                  'Editar Jornada',
                ),
                subtitle: Text(
                  _isOpen
                      ? 'Editar los detalles de esta jornada'
                      : 'Las jornadas cerradas no pueden ser editadas',
                ),
                trailing: _isOpen
                    ? const Icon(
                        Icons.chevron_right,
                      )
                    : const Icon(
                        Icons.lock,
                      ),
                enabled: _isOpen,
                onTap:
                    _isOpen ? _editSession : null,
              ),
            ),

            if (_isOpen) ...[
              const SizedBox(
                height: 12,
              ),
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.lock,
                  ),
                  title: const Text(
                    'Cerrar Jornada',
                  ),
                  subtitle: const Text(
                    'Finalizar esta jornada y marcarla como cerrada',
                  ),
                  onTap: _closeSession,
                ),
              ),
            ],

            const SizedBox(
              height: 12,
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.point_of_sale,
                  color: _isOpen
                      ? null
                      : Colors.grey,
                ),
                title: const Text(
                  'Intentos de Venta',
                ),
                subtitle: Text(
                  _isOpen
                      ? 'Registrar Intentos de Venta'
                      : 'La jornada está cerrada',
                ),
                trailing: _isOpen
                    ? const Icon(
                        Icons.chevron_right,
                      )
                    : const Icon(
                        Icons.lock,
                      ),
                enabled: _isOpen,
                onTap: _isOpen
                    ? _registerSaleAttempt
                    : null,
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.receipt_long,
                ),
                title: const Text(
                  'Gastos',
                ),
                subtitle: const Text(
                  'Registrar Gastos',
                ),
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.analytics,
                ),
                title: const Text(
                  'Reportes',
                ),
                subtitle: const Text(
                  'Ver reportes de desempeño y progreso',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
