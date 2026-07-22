import 'package:flutter/material.dart';
import '../../../../app/dependencies.dart';
import '../../../daily_sessions/data/models/daily_session_model.dart';
import '../../data/models/sales_attempt_list_item_model.dart';
import 'sales_attempt_form_page.dart';
import '../widgets/sales_attempt_card.dart';
import 'sales_attempt_detail_page.dart';

class SalesAttemptsPage extends StatefulWidget {
  final DailySession session;

  const SalesAttemptsPage({
    super.key,
    required this.session,
  });

  @override
  State<SalesAttemptsPage> createState() =>
      _SalesAttemptsPageState();
}

class _SalesAttemptsPageState
    extends State<SalesAttemptsPage> {
  List<SalesAttemptListItemModel> _attempts =
      [];

  bool _isLoading = true;


  @override
  void initState() {
    super.initState();

    _loadAttempts();
  }

  Future<void> _openDetail(
    int attemptId,
  ) async {
    final detail =
        await AppDependencies
            .salesAttemptRepository
            .findDetailById(
      attemptId,
    );


    if (detail == null) {
      return;
    }


    if (!mounted) return;


    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SalesAttemptDetailPage(
          detail: detail,
        ),
      ),
    );
  }


  Future<void> _loadAttempts() async {
    try {
      setState(() {
        _isLoading = true;
      });


      final attempts =
          await AppDependencies
              .salesAttemptRepository
              .findListItemsBySession(
            widget.session.id!,
          );


      if (!mounted) return;


      setState(() {
        _attempts = attempts;
        _isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;


      setState(() {
        _isLoading = false;
      });


      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Error cargando intentos:\n$e',
          ),
        ),
      );
    }
  }


  Future<void> _newAttempt() async {
    final result =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SalesAttemptFormPage(
          session: widget.session,
        ),
      ),
    );


    if (result == true) {
      await _loadAttempts();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Intentos de Venta',
            ),
            Text(
              widget.session.sessionDate,
              style: const TextStyle(
                fontSize: 13,
                fontWeight:
                    FontWeight.normal,
              ),
            ),
          ],
        ),
      ),

      body: _isLoading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : _attempts.isEmpty
              ? RefreshIndicator(
                  onRefresh:
                      _loadAttempts,
                  child: ListView(
                    children: const [
                      SizedBox(
                        height: 220,
                      ),
                      Center(
                        child: Text(
                          'Aún no existen intentos registrados.',
                        ),
                      ),
                    ],
                  ),
                )

              : RefreshIndicator(
                  onRefresh:
                      _loadAttempts,

                  child: ListView.builder(
                    itemCount:
                        _attempts.length,

                    itemBuilder:
                        (context, index) {

                      final attempt =
                          _attempts[index];

                      return SalesAttemptCard(
                        attempt: attempt,
                        onTap: () {
                          _openDetail(
                            attempt.id,
                          );
                        },
                      );

                    },
                  ),
                ),


      floatingActionButton:
          FloatingActionButton(
        onPressed: _newAttempt,

        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}