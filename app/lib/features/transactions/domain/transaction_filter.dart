/// Modelo de filtros para el historial de transacciones (RF-18, RF-46).
class TransactionFilter {
  const TransactionFilter({
    this.startDate,
    this.endDate,
    this.categoryId,
    this.transactionTypeId,
    this.accountId,
  });

  final DateTime? startDate;
  final DateTime? endDate;
  final int? categoryId;
  final int? transactionTypeId;
  final int? accountId;
}
