import 'package:flutter/material.dart';

import '../../data/models/sales_attempt_list_item_model.dart';
import '../../data/models/sales_attempt_model.dart';

class SalesAttemptCard extends StatelessWidget {
  final SalesAttemptListItemModel attempt;

  final VoidCallback? onTap;

  const SalesAttemptCard({
    super.key,
    required this.attempt,
    this.onTap,
  });


  String _resultText(
    SalesAttemptResult result,
  ) {
    switch (result) {
      case SalesAttemptResult.sale:
        return 'Venta';

      case SalesAttemptResult.noSale:
        return 'Sin venta';
    }
  }


  IconData _resultIcon(
    SalesAttemptResult result,
  ) {
    switch (result) {
      case SalesAttemptResult.sale:
        return Icons.check_circle;

      case SalesAttemptResult.noSale:
        return Icons.cancel;
    }
  }


  String _formatTime(
    DateTime dateTime,
  ) {
    final hour =
        dateTime.hour
            .toString()
            .padLeft(2, '0');

    final minute =
        dateTime.minute
            .toString()
            .padLeft(2, '0');

    return '$hour:$minute';
  }


  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      child: ListTile(
        onTap: onTap,
        leading: Icon(
          _resultIcon(
            attempt.result,
          ),
        ),

        title: Text(
          _resultText(
            attempt.result,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              'Hora: ${_formatTime(
                attempt.attemptDateTime,
              )}',
            ),

            Text(
              'Ruta: ${attempt.routeName}',
            ),

            Text(
              'Estrategia: ${attempt.strategyName}',
            ),

          ],
        ),


        trailing:
            attempt.result ==
                    SalesAttemptResult.sale
                ? Text(
                    '\$${attempt.totalSaleAmount.toStringAsFixed(0)}',
                  )
                : null,
      ),
    );
  }
}