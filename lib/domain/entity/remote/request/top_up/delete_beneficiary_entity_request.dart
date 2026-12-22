import 'package:financial_house_task/domain/base/usecase/base_usecase_params.dart';

class DeleteBeneficiaryEntityRequest extends BaseUsecaseParams {
  const DeleteBeneficiaryEntityRequest({required this.beneficiaryId});

  final String beneficiaryId;
}
