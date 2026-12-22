import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';

abstract interface class TopUpRepository {
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> getWallet();

  Future<ApiResult<BaseResponseEntity<List<BeneficiaryEntityResponse>>>>
  getBeneficiaries();
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  addBeneficiary(String nickname, String phoneNumber);
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  editBeneficiary(String beneficiaryId, String nickname);

  Future<ApiResult<BaseResponseEntity<void>>> deleteBeneficiary(
    String beneficiaryId,
  );

  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> submitTopUp(
    WalletEntityResponse wallet,
    TopUpTransactionEntityResponse transaction,
  );
}
