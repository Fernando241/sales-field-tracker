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

    _repository = AppDependencies.productRepository;
  }

  Future<List<ProductModel>> _loadProducts() {
    return _repository.findAll();
  }

  Future<void> _openCreateForm() async {
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductFormPage(),
      ),
    );

    if (created == true) {
      setState(() {});
    }
  }

  Future<void> _openEditForm(
    ProductModel product,
  ) async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormPage(
          product: product,
        ),
      ),
    );

    if (updated == true) {
      setState(() {});
    }
  }

  Future<void> _deleteProduct(
    ProductModel product,
  ) async {
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (_) {
            return AlertDialog(
              title: const Text(
                'Delete Product',
              ),
              content: Text(
                'Are you sure you want to delete "${product.name}"?',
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
                    'Delete',
                  ),
                ),
              ],
            );
          },
        );

    if (confirmed != true) {
      return;
    }

    await _repository.delete(product.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} deleted',
        ),
      ),
    );

    setState(() {});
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
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          final products =
              snapshot.data ?? [];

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
                    const SizedBox(
                      height: 12,
                    ),
            itemBuilder: (
              context,
              index,
            ) {
              final product =
                  products[index];

              return Card(
                child: ListTile(
                  onTap: () =>
                      _openEditForm(
                        product,
                      ),
                  title: Text(
                    product.name,
                  ),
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
                  trailing: Row(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () =>
                            _openEditForm(
                              product,
                            ),
                        icon: const Icon(
                          Icons.edit,
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            _deleteProduct(
                              product,
                            ),
                        icon: const Icon(
                          Icons.delete,
                        ),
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
        onPressed:
            _openCreateForm,
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}