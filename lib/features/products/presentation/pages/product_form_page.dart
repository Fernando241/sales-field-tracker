import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/product_model.dart';

class ProductFormPage extends StatefulWidget {
  final ProductModel? product;

  const ProductFormPage({
    super.key,
    this.product,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  final _purchasePriceController = TextEditingController();

  final _salePriceController = TextEditingController();

  bool _isActive = true;

  bool _isSaving = false;

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    if (widget.product != null) {
      _nameController.text = widget.product!.name;

      _purchasePriceController.text =
          widget.product!.currentPurchasePrice.toString();

      _salePriceController.text =
          widget.product!.currentSalePrice.toString();

      _isActive = widget.product!.isActive;
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final now = DateTime.now();

      if (isEditing) {
        final updatedProduct = widget.product!.copyWith(
          name: _nameController.text.trim(),
          currentPurchasePrice: int.parse(
            _purchasePriceController.text,
          ),
          currentSalePrice: int.parse(
            _salePriceController.text,
          ),
          isActive: _isActive,
          updatedAt: now,
        );

        await AppDependencies.productRepository.update(
          updatedProduct,
        );
      } else {
        final product = ProductModel(
          name: _nameController.text.trim(),
          currentPurchasePrice: int.parse(
            _purchasePriceController.text,
          ),
          currentSalePrice: int.parse(
            _salePriceController.text,
          ),
          isActive: _isActive,
          createdAt: now,
          updatedAt: now,
        );

        await AppDependencies.productRepository.create(
          product,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _purchasePriceController.dispose();
    _salePriceController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? 'Edit Product'
              : 'New Product',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Name is required';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _purchasePriceController,
                keyboardType:
                    TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Purchase Price',
                ),
                validator: (value) {
                  final number =
                      int.tryParse(value ?? '');

                  if (number == null) {
                    return 'Invalid value';
                  }

                  if (number < 0) {
                    return 'Cannot be negative';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _salePriceController,
                keyboardType:
                    TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Sale Price',
                ),
                validator: (value) {
                  final number =
                      int.tryParse(value ?? '');

                  if (number == null) {
                    return 'Invalid value';
                  }

                  if (number < 0) {
                    return 'Cannot be negative';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Active'),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed:
                    _isSaving ? null : _save,
                child: Text(
                  _isSaving
                      ? 'Saving...'
                      : isEditing
                          ? 'Update Product'
                          : 'Save Product',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}