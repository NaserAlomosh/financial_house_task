import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/edit_beneficiary_entity_request.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class EditBeneficiaryUsecase
    extends
        BaseRemoteUsecase<
          BeneficiaryEntityResponse,
          EditBeneficiaryEntityRequest
        > {
  const EditBeneficiaryUsecase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>> call(
    EditBeneficiaryEntityRequest request,
  ) => _repository.editBeneficiary(request.beneficiaryId, request.nickname);
}
