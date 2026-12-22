import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/delete_beneficiary_entity_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DeleteBeneficiaryUsecase
    extends BaseRemoteUsecase<void, DeleteBeneficiaryEntityRequest> {
  const DeleteBeneficiaryUsecase(this._repository);

  final TopUpRepository _repository;

  @override
  Future<ApiResult<BaseResponseEntity<void>>> call(
    DeleteBeneficiaryEntityRequest request,
  ) => _repository.deleteBeneficiary(request.beneficiaryId);
}
