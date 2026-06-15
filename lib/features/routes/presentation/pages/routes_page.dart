import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/route_model.dart';
import '../../data/repositories/route_repository.dart';
import 'route_form_page.dart';

class RoutesPage extends StatefulWidget {
  const RoutesPage({super.key});

  @override
  State<RoutesPage> createState() => _RoutesPageState();
}

class _RoutesPageState extends State<RoutesPage> {
  late final RouteRepository _repository;

  @override
  void initState() {
    super.initState();

    _repository = AppDependencies.routeRepository;
  }

  Future<List<RouteModel>> _loadRoutes() {
    return _repository.findAll();
  }

  Future<void> _openCreateForm() async {
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const RouteFormPage(),
      ),
    );

    if (created == true) {
      setState(() {});
    }
  }

  Future<void> _openEditForm(
    RouteModel route,
  ) async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => RouteFormPage(
          route: route,
        ),
      ),
    );

    if (updated == true) {
      setState(() {});
    }
  }

  Future<void> _deleteRoute(
    RouteModel route,
  ) async {
    final confirmed =
        await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            'Delete Route',
          ),
          content: Text(
            'Are you sure you want to delete "${route.name}"?',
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

    await _repository.delete(route.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content: Text(
          '${route.name} deleted',
        ),
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Routes'),
      ),
      body: FutureBuilder<List<RouteModel>>(
        future: _loadRoutes(),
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

          final routes = snapshot.data ?? [];

          if (routes.isEmpty) {
            return const Center(
              child: Text(
                'No routes registered yet.',
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: routes.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final route = routes[index];

              return Card(
                child: ListTile(
                  onTap: () =>
                      _openEditForm(route),
                  title: Text(route.name),
                  subtitle: Text(
                    route.isActive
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
                              route,
                            ),
                        icon: const Icon(
                          Icons.edit,
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            _deleteRoute(
                              route,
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
        onPressed: _openCreateForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}