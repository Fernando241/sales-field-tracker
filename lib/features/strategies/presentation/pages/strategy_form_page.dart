import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/strategy_model.dart';

class StrategyFormPage extends StatefulWidget {
  final StrategyModel? strategy;

  const StrategyFormPage({
    super.key,
    this.strategy,
  });

  @override
  State<StrategyFormPage> createState() =>
      _StrategyFormPageState();
}

class _StrategyFormPageState
    extends State<StrategyFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController =
      TextEditingController();

  bool _isActive = true;

  bool _isSaving = false;

  bool get isEditing =>
      widget.strategy != null;

  @override
  void initState() {
    super.initState();

    if (widget.strategy != null) {
      _nameController.text =
          widget.strategy!.name;

      _isActive =
          widget.strategy!.isActive;
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final now = DateTime.now();

      if (isEditing) {
        final updatedStrategy =
            widget.strategy!.copyWith(
          name:
              _nameController.text.trim(),
          isActive: _isActive,
          updatedAt: now,
        );

        await AppDependencies
            .strategyRepository
            .update(updatedStrategy);
      } else {
        final strategy =
            StrategyModel(
          name:
              _nameController.text.trim(),
          isActive: _isActive,
          createdAt: now,
          updatedAt: now,
        );

        await AppDependencies
            .strategyRepository
            .create(strategy);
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
              ? 'Edit Strategy'
              : 'New Strategy',
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller:
                    _nameController,
                decoration:
                    const InputDecoration(
                  labelText: 'Name',
                ),
                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return 'Name is required';
                  }

                  return null;
                },
              ),
              const SizedBox(
                height: 16,
              ),
              SwitchListTile(
                title:
                    const Text('Active'),
                value: _isActive,
                onChanged: (value) {
                  setState(() {
                    _isActive = value;
                  });
                },
              ),
              const SizedBox(
                height: 24,
              ),
              FilledButton(
                onPressed: _isSaving
                    ? null
                    : _save,
                child: Text(
                  _isSaving
                      ? 'Saving...'
                      : isEditing
                          ? 'Update Strategy'
                          : 'Save Strategy',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}