import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/submit_top_up_entity_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SubmitTopUpUsecase
    extends BaseRemoteUsecase<WalletEntityResponse, SubmitTopUpEntityRequest> {
  const SubmitTopUpUsecase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> call(
    SubmitTopUpEntityRequest request,
  ) => _repository.submitTopUp(request.wallet, request.transaction);
}
