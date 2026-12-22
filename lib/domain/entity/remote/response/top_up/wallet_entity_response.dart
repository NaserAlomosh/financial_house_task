import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';

class WalletEntityResponse {
  const WalletEntityResponse({
    required this.balanceFils,
    required this.isVerified,
    required this.feeFils,
    required this.options,
    required this.transactions,
  });

  final int balanceFils;
  final bool isVerified;
  final int feeFils;
  final List<int> options;
  final List<TopUpTransactionEntityResponse> transactions;
}
