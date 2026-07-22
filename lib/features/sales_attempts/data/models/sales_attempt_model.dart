enum SalesAttemptResult {
  sale,
  noSale,
}

class SalesAttemptModel {
  final int? id;

  final int dailySessionId;

  final String attemptDatetime;

  final int routeId;

  final int strategyId;

  final SalesAttemptResult result;

  final double totalSaleAmount;

  final double totalCostAmount;

  final double totalProfitAmount;

  final String createdAt;

  const SalesAttemptModel({
    this.id,
    required this.dailySessionId,
    required this.attemptDatetime,
    required this.routeId,
    required this.strategyId,
    required this.result,
    required this.totalSaleAmount,
    required this.totalCostAmount,
    required this.totalProfitAmount,
    required this.createdAt,
  });

  factory SalesAttemptModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return SalesAttemptModel(
      id: map['id'] as int?,
      dailySessionId:
          map['daily_session_id'] as int,
      attemptDatetime:
          map['attempt_datetime'] as String,
      routeId: map['route_id'] as int,
      strategyId: map['strategy_id'] as int,
      result:
          (map['result'] as String) == 'sale'
              ? SalesAttemptResult.sale
              : SalesAttemptResult.noSale,
      totalSaleAmount:
          (map['total_sale_amount'] as num)
              .toDouble(),
      totalCostAmount:
          (map['total_cost_amount'] as num)
              .toDouble(),
      totalProfitAmount:
          (map['total_profit_amount'] as num)
              .toDouble(),
      createdAt:
          map['created_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'daily_session_id': dailySessionId,
      'attempt_datetime': attemptDatetime,
      'route_id': routeId,
      'strategy_id': strategyId,
      'result':
          result == SalesAttemptResult.sale
              ? 'sale'
              : 'no_sale',
      'total_sale_amount': totalSaleAmount,
      'total_cost_amount': totalCostAmount,
      'total_profit_amount':
          totalProfitAmount,
      'created_at': createdAt,
    };
  }

  SalesAttemptModel copyWith({
    int? id,
    int? dailySessionId,
    String? attemptDatetime,
    int? routeId,
    int? strategyId,
    SalesAttemptResult? result,
    double? totalSaleAmount,
    double? totalCostAmount,
    double? totalProfitAmount,
    String? createdAt,
  }) {
    return SalesAttemptModel(
      id: id ?? this.id,
      dailySessionId:
          dailySessionId ??
          this.dailySessionId,
      attemptDatetime:
          attemptDatetime ??
          this.attemptDatetime,
      routeId: routeId ?? this.routeId,
      strategyId:
          strategyId ?? this.strategyId,
      result: result ?? this.result,
      totalSaleAmount:
          totalSaleAmount ??
          this.totalSaleAmount,
      totalCostAmount:
          totalCostAmount ??
          this.totalCostAmount,
      totalProfitAmount:
          totalProfitAmount ??
          this.totalProfitAmount,
      createdAt:
          createdAt ?? this.createdAt,
    );
  }
}