import 'package:financial_house_task/domain/base/usecase/base_usecase_params.dart';

class AddBeneficiaryEntityRequest extends BaseUsecaseParams {
  const AddBeneficiaryEntityRequest({
    required this.nickname,
    required this.phoneNumber,
  });

  final String nickname;
  final String phoneNumber;
}
