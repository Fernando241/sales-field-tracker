import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
import 'product_form_page.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late final ProductRepository _repository;

  @override
  void initState() {
    super.initState();

    _repository =
        AppDependencies.productRepository;
  }

  Future<List<ProductModel>> _loadProducts() {
    return _repository.findAll();
  }

  Future<void> _openCreateForm() async {
    final created =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const ProductFormPage(),
      ),
    );

    if (created == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: _loadProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          final products = snapshot.data ?? [];

          if (products.isEmpty) {
            return const Center(
              child: Text(
                'No products registered yet.',
              ),
            );
          }

          return ListView.separated(
            padding:
                const EdgeInsets.all(16),
            itemCount: products.length,
            separatorBuilder:
                (_, __) =>
                    const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final product =
                  products[index];

              return Card(
                child: ListTile(
                  title: Text(product.name),
                  subtitle: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Text(
                        'Purchase Price: ${product.currentPurchasePrice}',
                      ),
                      Text(
                        'Sale Price: ${product.currentSalePrice}',
                      ),
                      Text(
                        product.isActive
                            ? 'Active'
                            : 'Inactive',
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: _openCreateForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}