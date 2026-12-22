import 'package:financial_house_task/domain/base/usecase/base_usecase_params.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';

class SubmitTopUpEntityRequest extends BaseUsecaseParams {
  const SubmitTopUpEntityRequest({
    required this.wallet,
    required this.transaction,
  });

  final WalletEntityResponse wallet;
  final TopUpTransactionEntityResponse transaction;
}
