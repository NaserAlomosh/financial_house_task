import 'package:financial_house_task/domain/base/usecase/base_usecase_params.dart';

class EditBeneficiaryEntityRequest extends BaseUsecaseParams {
  const EditBeneficiaryEntityRequest({
    required this.beneficiaryId,
    required this.nickname,
  });

  final String beneficiaryId;
  final String nickname;
}
