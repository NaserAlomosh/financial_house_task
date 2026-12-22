import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase.dart';
import 'package:financial_house_task/domain/base/usecase/no_params.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetWalletUsecase
    extends BaseRemoteUsecase<WalletEntityResponse, NoParams> {
  const GetWalletUsecase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> call(
    NoParams params,
  ) => _repository.getWallet();
}
