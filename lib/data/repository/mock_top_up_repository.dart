import 'package:financial_house_task/data/model/remote/request/top_up/edit_beneficiary_request_model.dart';
import 'package:financial_house_task/data/model/remote/request/top_up/add_beneficiary_request_model.dart';
import 'package:financial_house_task/data/model/remote/request/top_up/submit_top_up_request_model.dart';
import 'package:financial_house_task/data/model/remote/request/top_up/top_up_transaction_request_model.dart';
import 'package:financial_house_task/data/networking/safe_request/safe_request.dart';
import 'package:financial_house_task/data/service/remote/api_service.dart';
import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: TopUpRepository)
class MockTopUpRepository implements TopUpRepository {
  MockTopUpRepository(
    this._apiService, {
    @Named('mockUserId') required this.userId,
  });

  final ApiService _apiService;
  final String userId;

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> getWallet() =>
      SafeRequest.execute<WalletEntityResponse>(
        request: () => _apiService.getWallet(userId),
      );

  @override
  Future<ApiResult<BaseResponseEntity<List<BeneficiaryEntityResponse>>>>
  getBeneficiaries() => SafeRequest.executeList<BeneficiaryEntityResponse>(
    request: () => _apiService.getBeneficiaries(userId, true),
  );

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  addBeneficiary(String nickname, String phoneNumber) =>
      SafeRequest.execute<BeneficiaryEntityResponse>(
        request: () => _apiService.addBeneficiary(
          AddBeneficiaryRequestModel(
            userId: userId,
            nickname: nickname,
            phoneNumber: phoneNumber,
            isActive: true,
          ),
        ),
      );

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  editBeneficiary(String beneficiaryId, String nickname) =>
      SafeRequest.execute<BeneficiaryEntityResponse>(
        request: () => _apiService.editBeneficiary(
          beneficiaryId,
          EditBeneficiaryRequestModel(nickname: nickname),
        ),
      );

  @override
  Future<ApiResult<BaseResponseEntity<void>>> deleteBeneficiary(
    String beneficiaryId,
  ) => SafeRequest.executeVoid(
    request: () => _apiService.deleteBeneficiary(beneficiaryId),
  );

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> submitTopUp(
    WalletEntityResponse wallet,
    TopUpTransactionEntityResponse transaction,
  ) => SafeRequest.execute<WalletEntityResponse>(
    request: () => _apiService.updateWallet(
      userId,
      SubmitTopUpRequestModel(
        balanceFils:
            wallet.balanceFils - transaction.amountFils - transaction.feeFils,
        transactions: [
          ...wallet.transactions,
          transaction,
        ].map(TopUpTransactionRequestModel.fromEntity).toList(growable: false),
      ),
    ),
  );
}
