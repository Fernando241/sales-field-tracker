import 'attempt_product_model.dart';

import 'sales_attempt_model.dart';

class SalesAttemptDetailModel {
  final SalesAttemptModel attempt;

  final List<AttemptProductModel> products;

  final String routeName;

  final String strategyName;


  const SalesAttemptDetailModel({
    required this.attempt,
    required this.products,
    required this.routeName,
    required this.strategyName,
  });


  double get totalSaleAmount =>
      attempt.totalSaleAmount;


  double get totalCostAmount =>
      attempt.totalCostAmount;


  double get totalProfitAmount =>
      attempt.totalProfitAmount;
}