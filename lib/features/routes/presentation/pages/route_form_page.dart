import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/route_model.dart';

class RouteFormPage extends StatefulWidget {
  final RouteModel? route;

  const RouteFormPage({
    super.key,
    this.route,
  });

  @override
  State<RouteFormPage> createState() => _RouteFormPageState();
}

class _RouteFormPageState extends State<RouteFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();

  bool _isActive = true;

  bool _isSaving = false;

  bool get isEditing => widget.route != null;

  @override
  void initState() {
    super.initState();

    if (widget.route != null) {
      _nameController.text = widget.route!.name;
      _isActive = widget.route!.isActive;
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
        final updatedRoute = widget.route!.copyWith(
          name: _nameController.text.trim(),
          isActive: _isActive,
          updatedAt: now,
        );

        await AppDependencies.routeRepository.update(
          updatedRoute,
        );
      } else {
        final route = RouteModel(
          name: _nameController.text.trim(),
          isActive: _isActive,
          createdAt: now,
          updatedAt: now,
        );

        await AppDependencies.routeRepository.create(
          route,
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

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? 'Edit Route'
              : 'New Route',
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
                          ? 'Update Route'
                          : 'Save Route',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}