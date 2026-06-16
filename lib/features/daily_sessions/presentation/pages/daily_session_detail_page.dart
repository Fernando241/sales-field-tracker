import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/daily_session_model.dart';
import 'daily_session_form_page.dart';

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

  Future<void> _closeSession() async {
    final confirmed =
        await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          'Close Session',
        ),
        content: const Text(
          'Once closed:\n\n'
          '• You will not be able to edit it.\n'
          '• You will not be able to delete it.\n'
          '• You will not be able to register new sales attempts.\n'
          '• You will not be able to register new expenses.\n\n'
          'This action cannot be undone.',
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
              'Cancel',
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
              'Close Session',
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
          'Session closed successfully.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Session',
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
                      'Sales Goal: \$${_session.salesGoal.toStringAsFixed(0)}',
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Attempts Goal: ${_session.attemptsGoal}',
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
                  'Edit Session',
                ),
                subtitle: Text(
                  _isOpen
                      ? 'Edit this session'
                      : 'Closed sessions cannot be edited',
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
                    'Close Session',
                  ),
                  subtitle: const Text(
                    'Finalize this session permanently',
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
                leading: const Icon(
                  Icons.point_of_sale,
                ),
                title: const Text(
                  'Sales Attempts',
                ),
                subtitle: const Text(
                  'Coming soon',
                ),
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
                  'Expenses',
                ),
                subtitle: const Text(
                  'Coming soon',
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
                  'Summary',
                ),
                subtitle: const Text(
                  'Coming soon',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}