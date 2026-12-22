import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/add_beneficiary_entity_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddBeneficiaryUsecase
    extends
        BaseRemoteUsecase<
          BeneficiaryEntityResponse,
          AddBeneficiaryEntityRequest
        > {
  const AddBeneficiaryUsecase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>> call(
    AddBeneficiaryEntityRequest request,
  ) => _repository.addBeneficiary(request.nickname, request.phoneNumber);
}
