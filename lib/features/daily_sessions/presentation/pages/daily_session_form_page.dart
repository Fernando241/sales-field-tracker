import 'package:flutter/material.dart';

import '../../../../app/dependencies.dart';
import '../../data/models/daily_session_model.dart';

class DailySessionFormPage extends StatefulWidget {
  final DailySession? session;

  const DailySessionFormPage({
    super.key,
    this.session,
  });

  @override
  State<DailySessionFormPage> createState() =>
      _DailySessionFormPageState();
}

class _DailySessionFormPageState
    extends State<DailySessionFormPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _dateController;
  late TextEditingController _salesGoalController;
  late TextEditingController _attemptsGoalController;

  bool _isSaving = false;

  bool get _isEditing =>
      widget.session != null;

  @override
  void initState() {
    super.initState();

    _dateController = TextEditingController(
      text: widget.session?.sessionDate ??
          DateTime.now()
              .toIso8601String()
              .split('T')
              .first,
    );

    _salesGoalController =
        TextEditingController(
      text: widget.session?.salesGoal
              .toString() ??
          '',
    );

    _attemptsGoalController =
        TextEditingController(
      text: widget.session?.attemptsGoal
              .toString() ??
          '',
    );
  }

  @override
  void dispose() {
    _dateController.dispose();
    _salesGoalController.dispose();
    _attemptsGoalController.dispose();

    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final now =
          DateTime.now().toIso8601String();

      final session = DailySession(
        id: widget.session?.id,
        sessionDate:
            _dateController.text.trim(),
        salesGoal: double.parse(
          _salesGoalController.text.trim(),
        ),
        attemptsGoal: int.parse(
          _attemptsGoalController.text
              .trim(),
        ),
        status:
            widget.session?.status ??
                'open',
        createdAt:
            widget.session?.createdAt ??
                now,
        updatedAt: now,
      );

      if (_isEditing) {
        await AppDependencies
            .dailySessionRepository
            .update(session);
      } else {
        await AppDependencies
            .dailySessionRepository
            .create(session);
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst(
                  'Exception: ',
                  '',
                ),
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

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final selectedDate =
        await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selectedDate == null) {
      return;
    }

    _dateController.text =
        selectedDate
            .toIso8601String()
            .split('T')
            .first;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? 'Editar Jornada'
              : 'Nueva Jornada',
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _dateController,
                readOnly: true,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Fecha de Jornada',
                  border:
                      OutlineInputBorder(),
                  suffixIcon:
                      Icon(Icons.calendar_today),
                ),
                onTap: _selectDate,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller:
                    _salesGoalController,
                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),
                decoration:
                    const InputDecoration(
                  labelText:
                      'Objetivo de Ventas',
                  border:
                      OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller:
                    _attemptsGoalController,
                keyboardType:
                    TextInputType.number,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Objetivo de Intentos',
                  border:
                      OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      _isSaving
                          ? null
                          : _save,
                  child: Text(
                    _isEditing
                        ? 'Actualizar'
                        : 'Crear',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}