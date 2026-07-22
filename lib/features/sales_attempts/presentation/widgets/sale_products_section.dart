import 'package:flutter/material.dart';

import '../../../products/data/models/product_model.dart';
import '../../data/models/sale_item_input.dart';
import 'sale_product_item.dart';

class SaleProductsSection extends StatelessWidget {
  final List<SaleItemInput> items;
  final List<ProductModel> products;

  final VoidCallback onAddProduct;

  final void Function(int index, int? productId) onProductChanged;
  final void Function(int index, int quantity) onQuantityChanged;
  final void Function(int index) onRemoveProduct;

  const SaleProductsSection({
    super.key,
    required this.items,
    required this.products,
    required this.onAddProduct,
    required this.onProductChanged,
    required this.onQuantityChanged,
    required this.onRemoveProduct,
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
              'Productos vendidos',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Aún no hay productos agregados.',
                ),
              ),

            ...List.generate(
              items.length,
              (index) => SaleProductItem(
                item: items[index],
                products: products,
                onProductChanged: (productId) {
                  onProductChanged(index, productId);
                },
                onQuantityChanged: (quantity) {
                  onQuantityChanged(index, quantity);
                },
                onRemove: () {
                  onRemoveProduct(index);
                },
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onAddProduct,
                icon: const Icon(Icons.add),
                label: const Text('Agregar producto'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}