class TopUpTransactionEntityResponse {
  const TopUpTransactionEntityResponse({
    required this.beneficiaryId,
    required this.amountFils,
    required this.feeFils,
    required this.createdAt,
  });

  final String beneficiaryId;
  final int amountFils;
  final int feeFils;
  final DateTime createdAt;
}
