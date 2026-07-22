import 'sales_attempt_model.dart';

class SalesAttemptListItemModel {
  final int id;

  final DateTime attemptDateTime;

  final SalesAttemptResult result;

  final String routeName;

  final String strategyName;

  final double totalSaleAmount;

  const SalesAttemptListItemModel({
    required this.id,
    required this.attemptDateTime,
    required this.result,
    required this.routeName,
    required this.strategyName,
    required this.totalSaleAmount,
  });
}