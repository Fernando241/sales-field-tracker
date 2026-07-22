import 'package:flutter/material.dart';

import '../../../products/data/models/product_model.dart';
import '../../data/models/sale_item_input.dart';

class SaleProductItem extends StatelessWidget {
  final SaleItemInput item;
  final List<ProductModel> products;

  final ValueChanged<int?> onProductChanged;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onRemove;

  const SaleProductItem({
    super.key,
    required this.item,
    required this.products,
    required this.onProductChanged,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<int>(
              initialValue: item.productId,
              decoration: const InputDecoration(
                labelText: 'Producto',
                border: OutlineInputBorder(),
              ),
              items: products
                  .map(
                    (product) => DropdownMenuItem<int>(
                      value: product.id,
                      child: Text(product.name),
                    ),
                  )
                  .toList(),
              onChanged: onProductChanged,
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: item.quantity.toString(),
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final quantity = int.tryParse(value);

                if (quantity != null && quantity > 0) {
                  onQuantityChanged(quantity);
                }
              },
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Eliminar producto'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}