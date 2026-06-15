import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/strategy_model.dart';
import '../../data/repositories/strategy_repository.dart';
import 'strategy_form_page.dart';

class StrategiesPage extends StatefulWidget {
  const StrategiesPage({super.key});

  @override
  State<StrategiesPage> createState() =>
      _StrategiesPageState();
}

class _StrategiesPageState
    extends State<StrategiesPage> {
  late final StrategyRepository
      _repository;

  @override
  void initState() {
    super.initState();

    _repository =
        AppDependencies.strategyRepository;
  }

  Future<List<StrategyModel>>
      _loadStrategies() {
    return _repository.findAll();
  }

  Future<void> _openCreateForm() async {
    final created =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const StrategyFormPage(),
      ),
    );

    if (created == true) {
      setState(() {});
    }
  }

  Future<void> _openEditForm(
    StrategyModel strategy,
  ) async {
    final updated =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            StrategyFormPage(
          strategy: strategy,
        ),
      ),
    );

    if (updated == true) {
      setState(() {});
    }
  }

  Future<void> _deleteStrategy(
    StrategyModel strategy,
  ) async {
    final confirmed =
        await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
              'Delete Strategy'),
          content: Text(
            'Are you sure you want to delete "${strategy.name}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                    context, false);
              },
              child:
                  const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                    context, true);
              },
              child:
                  const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    await _repository.delete(
      strategy.id!,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          '${strategy.name} deleted',
        ),
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Strategies'),
      ),
      body:
          FutureBuilder<List<StrategyModel>>(
        future: _loadStrategies(),
        builder:
            (context, snapshot) {
          if (snapshot
                  .connectionState ==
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

          final strategies =
              snapshot.data ?? [];

          if (strategies.isEmpty) {
            return const Center(
              child: Text(
                'No strategies registered yet.',
              ),
            );
          }

          return ListView.separated(
            padding:
                const EdgeInsets.all(
                    16),
            itemCount:
                strategies.length,
            separatorBuilder:
                (_, __) =>
                    const SizedBox(
              height: 12,
            ),
            itemBuilder:
                (context, index) {
              final strategy =
                  strategies[index];

              return Card(
                child: ListTile(
                  onTap: () =>
                      _openEditForm(
                          strategy),
                  title:
                      Text(strategy.name),
                  subtitle: Text(
                    strategy.isActive
                        ? 'Active'
                        : 'Inactive',
                  ),
                  trailing: Row(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () =>
                            _openEditForm(
                                strategy),
                        icon:
                            const Icon(
                          Icons.edit,
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            _deleteStrategy(
                                strategy),
                        icon:
                            const Icon(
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
        onPressed: _openCreateForm,
        child:
            const Icon(Icons.add),
      ),
    );
  }
}