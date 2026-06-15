import 'package:flutter/material.dart';

import '../../data/models/daily_session_model.dart';

class DailySessionDetailPage extends StatelessWidget {
  final DailySession session;

  const DailySessionDetailPage({
    super.key,
    required this.session,
  });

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
                      session.sessionDate,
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
                          session.status,
                        ),
                      ),
                      backgroundColor:
                          _statusColor(
                        session.status,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Sales Goal: \$${session.salesGoal.toStringAsFixed(0)}',
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Attempts Goal: ${session.attemptsGoal}',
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
                leading: const Icon(
                  Icons.edit,
                ),
                title: const Text(
                  'Edit Session',
                ),
                subtitle: const Text(
                  'Available only while session is open',
                ),
              ),
            ),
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