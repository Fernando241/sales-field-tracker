import 'package:flutter/material.dart';

import '../../data/models/sales_attempt_detail_model.dart';
import '../../data/models/sales_attempt_model.dart';


class SalesAttemptDetailPage extends StatelessWidget {
  final SalesAttemptDetailModel detail;


  const SalesAttemptDetailPage({
    super.key,
    required this.detail,
  });


  String _resultText(
    SalesAttemptResult result,
  ) {
    switch (result) {
      case SalesAttemptResult.sale:
        return 'Venta realizada';

      case SalesAttemptResult.noSale:
        return 'Sin venta';
    }
  }


  String _formatDateTime(
    String value,
  ) {
    final dateTime =
        DateTime.parse(value);


    final day =
        dateTime.day
            .toString()
            .padLeft(2, '0');

    final month =
        dateTime.month
            .toString()
            .padLeft(2, '0');

    final year =
        dateTime.year.toString();


    final hour =
        dateTime.hour
            .toString()
            .padLeft(2, '0');

    final minute =
        dateTime.minute
            .toString()
            .padLeft(2, '0');


    return '$day/$month/$year $hour:$minute';
  }


  Widget _infoRow(
    String label,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          SizedBox(
            width: 120,
            child: Text(
              label,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,
            ),
          ),

        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    final attempt =
        detail.attempt;


    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Detalle de Intento',
        ),
      ),


      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(16),


        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,


          children: [


            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(16),


                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,


                  children: [

                    Text(
                      'Información general',
                      style:
                          Theme.of(context)
                              .textTheme
                              .titleMedium,
                    ),


                    const SizedBox(
                      height: 12,
                    ),


                    _infoRow(
                      'Fecha:',
                      _formatDateTime(
                        attempt.attemptDatetime,
                      ),
                    ),


                    _infoRow(
                      'Resultado:',
                      _resultText(
                        attempt.result,
                      ),
                    ),


                    _infoRow(
                      'Ruta:',
                      detail.routeName,
                    ),


                    _infoRow(
                      'Estrategia:',
                      detail.strategyName,
                    ),

                  ],
                ),
              ),
            ),


            const SizedBox(
              height: 16,
            ),


            Text(
              'Productos vendidos',
              style:
                  Theme.of(context)
                      .textTheme
                      .titleMedium,
            ),


            const SizedBox(
              height: 8,
            ),


            if (detail.products.isEmpty)

              const Card(
                child: Padding(
                  padding:
                      EdgeInsets.all(16),
                  child: Text(
                    'No hay productos asociados.',
                  ),
                ),
              )


            else

              ...detail.products.map(

                (product) {

                  return Card(

                    child: ListTile(

                      title: Text(
                        product
                            .productNameSnapshot,
                      ),


                      subtitle: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            'Cantidad: ${product.quantity}',
                          ),


                          Text(
                            'Precio: \$${product.salePriceSnapshot.toStringAsFixed(0)}',
                          ),


                          Text(
                            'Subtotal: \$${product.subtotalSale.toStringAsFixed(0)}',
                          ),

                        ],
                      ),

                    ),
                  );

                },
              ),


            const SizedBox(
              height: 16,
            ),


            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(16),


                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,


                  children: [

                    Text(
                      'Resumen financiero',
                      style:
                          Theme.of(context)
                              .textTheme
                              .titleMedium,
                    ),


                    const SizedBox(
                      height: 12,
                    ),


                    _infoRow(
                      'Venta:',
                      '\$${detail.totalSaleAmount.toStringAsFixed(0)}',
                    ),


                    _infoRow(
                      'Costo:',
                      '\$${detail.totalCostAmount.toStringAsFixed(0)}',
                    ),


                    _infoRow(
                      'Ganancia:',
                      '\$${detail.totalProfitAmount.toStringAsFixed(0)}',
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}