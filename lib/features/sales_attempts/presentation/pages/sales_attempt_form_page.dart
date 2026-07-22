import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';

import '../../../daily_sessions/data/models/daily_session_model.dart';

import '../../../products/data/models/product_model.dart';
import '../../../routes/data/models/route_model.dart';
import '../../../strategies/data/models/strategy_model.dart';

import '../../data/models/sale_item_input.dart';
import '../../data/models/sales_attempt_model.dart';

import '../widgets/attempt_basic_info_section.dart';
import '../widgets/sale_products_section.dart';
import '../widgets/sales_attempt_actions.dart';

class SalesAttemptFormPage extends StatefulWidget {
  final DailySession session;

  const SalesAttemptFormPage({
    super.key,
    required this.session,
  });

  @override
  State<SalesAttemptFormPage> createState() =>
      _SalesAttemptFormPageState();
}

class _SalesAttemptFormPageState
    extends State<SalesAttemptFormPage> {
  final _formKey =
      GlobalKey<FormState>();

  bool _isLoading = true;

  bool _isSaving = false;

  List<ProductModel> _products = [];

  List<RouteModel> _routes = [];

  List<StrategyModel> _strategies = [];

  final List<SaleItemInput> _saleItems =
      [];

  late DateTime _attemptDateTime;

  int? _selectedRouteId;

  int? _selectedStrategyId;

  SalesAttemptResult _result =
      SalesAttemptResult.noSale;

  @override
  void initState() {
    super.initState();

    _attemptDateTime = DateTime.now();

    _loadCatalogs();
  }

  Future<void> _loadCatalogs() async {
    try {
      final products =
          await AppDependencies
              .productRepository
              .findAll();

      final routes =
          await AppDependencies
              .routeRepository
              .findAll();

      final strategies =
          await AppDependencies
              .strategyRepository
              .findAll();

      if (!mounted) return;

      setState(() {
        _products = products;

        _routes = routes;

        _strategies = strategies;

        if (_routes.isNotEmpty) {
          _selectedRouteId =
              _routes.first.id;
        }

        if (_strategies.isNotEmpty) {
          _selectedStrategyId =
              _strategies.first.id;
        }

        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          content: Text(
            'Error cargando catálogos:\n$e',
          ),
        ),
      );

      setState(() {
        _isLoading = false;
      });
    }
  }

  void _addProduct() {
    if (_products.isEmpty) {
      return;
    }

    setState(() {
      _saleItems.add(
        SaleItemInput(
          productId: _products.first.id!,
          quantity: 1,
        ),
      );
    });
  }

  void _removeProduct(int index) {
    setState(() {
      _saleItems.removeAt(index);
    });
  }

  void _changeProduct(
    int index,
    int? productId,
  ) {
    if (productId == null) {
      return;
    }

    setState(() {
      _saleItems[index] =
          SaleItemInput(
        productId: productId,
        quantity:
            _saleItems[index].quantity,
      );
    });
  }

  void _changeQuantity(
    int index,
    int quantity,
  ) {
    setState(() {
      _saleItems[index] =
          SaleItemInput(
        productId:
            _saleItems[index].productId,
        quantity: quantity,
      );
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedRouteId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debe seleccionar una ruta.',
          ),
        ),
      );
      return;
    }

    if (_selectedStrategyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debe seleccionar una estrategia.',
          ),
        ),
      );
      return;
    }

    if (_result == SalesAttemptResult.sale &&
        _saleItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debe agregar al menos un producto.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final transactionService =
          AppDependencies
              .salesAttemptTransactionService;

      if (_result == SalesAttemptResult.sale) {
        await transactionService.registerSale(
          dailySessionId: widget.session.id!,
          attemptDateTime: _attemptDateTime,
          routeId: _selectedRouteId!,
          strategyId: _selectedStrategyId!,
          items: _saleItems,
        );
      } else {
        await transactionService.registerNoSale(
          dailySessionId: widget.session.id!,
          attemptDateTime: _attemptDateTime,
          routeId: _selectedRouteId!,
          strategyId: _selectedStrategyId!,
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _result == SalesAttemptResult.sale
                ? 'Venta registrada correctamente.'
                : 'Intento sin venta registrado correctamente.',
          ),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error al registrar el intento:\n$e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Nuevo Intento de Venta',
          ),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nuevo Intento de Venta',
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,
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
                          'Jornada',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium,
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Text(
                          widget.session.sessionDate,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                AttemptBasicInfoSection(
                  attemptDateTime:
                      _attemptDateTime,
                  routes: _routes,
                  strategies: _strategies,
                  selectedRouteId:
                      _selectedRouteId,
                  selectedStrategyId:
                      _selectedStrategyId,
                  result: _result,
                  onDateChanged: (date) {
                    setState(() {
                      _attemptDateTime =
                          date;
                    });
                  },
                  onRouteChanged: (routeId) {
                    setState(() {
                      _selectedRouteId =
                          routeId;
                    });
                  },
                  onStrategyChanged:
                      (strategyId) {
                    setState(() {
                      _selectedStrategyId =
                          strategyId;
                    });
                  },
                  onResultChanged:
                      (result) {
                    setState(() {
                      _result = result;
                    });
                  },
                ),

                const SizedBox(height: 16),
                                if (_result ==
                    SalesAttemptResult.sale)
                  ...[
                    SaleProductsSection(
                      items: _saleItems,
                      products: _products,
                      onAddProduct:
                          _addProduct,
                      onProductChanged:
                          _changeProduct,
                      onQuantityChanged:
                          _changeQuantity,
                      onRemoveProduct:
                          _removeProduct,
                    ),

                    const SizedBox(
                      height: 24,
                    ),
                  ],

                SalesAttemptActions(
                  isSaving: _isSaving,
                  onSave: _save,
                  onCancel: _cancel,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}