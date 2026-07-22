import 'package:flutter/material.dart';

import '../../data/models/sales_attempt_model.dart';
import '../../../routes/data/models/route_model.dart';
import '../../../strategies/data/models/strategy_model.dart';

class AttemptBasicInfoSection extends StatelessWidget {
  final DateTime attemptDateTime;
  final List<RouteModel> routes;
  final List<StrategyModel> strategies;

  final int? selectedRouteId;
  final int? selectedStrategyId;
  final SalesAttemptResult result;

  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<int?> onRouteChanged;
  final ValueChanged<int?> onStrategyChanged;
  final ValueChanged<SalesAttemptResult> onResultChanged;

  const AttemptBasicInfoSection({
    super.key,
    required this.attemptDateTime,
    required this.routes,
    required this.strategies,
    required this.selectedRouteId,
    required this.selectedStrategyId,
    required this.result,
    required this.onDateChanged,
    required this.onRouteChanged,
    required this.onStrategyChanged,
    required this.onResultChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información del intento',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),

            _DateField(
              value: attemptDateTime,
              onChanged: onDateChanged,
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<int>(
              initialValue: selectedRouteId,
              decoration: const InputDecoration(
                labelText: 'Ruta',
                border: OutlineInputBorder(),
              ),
              items: routes
                  .map(
                    (route) => DropdownMenuItem<int>(
                      value: route.id,
                      child: Text(route.name),
                    ),
                  )
                  .toList(),
              onChanged: onRouteChanged,
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<int>(
              initialValue: selectedStrategyId,
              decoration: const InputDecoration(
                labelText: 'Estrategia',
                border: OutlineInputBorder(),
              ),
              items: strategies
                  .map(
                    (strategy) => DropdownMenuItem<int>(
                      value: strategy.id,
                      child: Text(strategy.name),
                    ),
                  )
                  .toList(),
              onChanged: onStrategyChanged,
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<SalesAttemptResult>(
              initialValue: result,
              decoration: const InputDecoration(
                labelText: 'Resultado',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem<SalesAttemptResult>(
                  value: SalesAttemptResult.sale,
                  child: Text('Venta'),
                ),
                DropdownMenuItem<SalesAttemptResult>(
                  value: SalesAttemptResult.noSale,
                  child: Text('Sin venta'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  onResultChanged(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  const _DateField({
    required this.value,
    required this.onChanged,
  });

  Future<void> _pickDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date == null) return;

    if (!context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
    );

    if (time == null) return;

    onChanged(
      DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _pickDate(context),
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Fecha y hora',
          border: OutlineInputBorder(),
        ),
        child: Text(
          '${value.day.toString().padLeft(2, '0')}/'
          '${value.month.toString().padLeft(2, '0')}/'
          '${value.year}  '
          '${value.hour.toString().padLeft(2, '0')}:'
          '${value.minute.toString().padLeft(2, '0')}',
        ),
      ),
    );
  }
}