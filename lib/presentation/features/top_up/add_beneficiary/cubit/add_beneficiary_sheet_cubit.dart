import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/constants/top_up_limits.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/add_beneficiary_usecase.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/add_beneficiary_entity_request.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/uae_mobile_number.dart';
import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'add_beneficiary_sheet_cubit.freezed.dart';
part 'add_beneficiary_sheet_state.dart';

@injectable
class AddBeneficiarySheetCubit extends BaseCubit<AddBeneficiarySheetState> {
  AddBeneficiarySheetCubit(this._addBeneficiary)
    : super(const AddBeneficiarySheetState());

  final AddBeneficiaryUsecase _addBeneficiary;

  final beneficiaryFormKey = GlobalKey<FormState>();
  final nicknameController = TextEditingController();
  final phoneController = TextEditingController();

  Future<BeneficiaryEntityResponse?> addBeneficiary(
    List<BeneficiaryEntityResponse> beneficiaries,
  ) async {
    if (state.isLoading ||
        beneficiaryFormKey.currentState?.validate() != true) {
      return null;
    }

    final name = nicknameController.text.trim();
    final normalizedPhone = UaeMobileNumber.normalize(phoneController.text);
    if (!_isValidBeneficiary(beneficiaries, normalizedPhone)) return null;

    emit(state.copyWith(isLoading: true));
    showLoading();
    final result = await _addBeneficiary(
      AddBeneficiaryEntityRequest(nickname: name, phoneNumber: normalizedPhone),
    );
    final beneficiary = result.when(
      success: (response) {
        showToastSuccess(title: 'Beneficiary added.');
        return response.content;
      },
      failure: (error) {
        showToastError(error: error);
        return null;
      },
    );
    emit(state.copyWith(isLoading: false));
    return beneficiary;
  }

  @override
  Future<void> close() {
    nicknameController.dispose();
    phoneController.dispose();
    return super.close();
  }

  bool _isValidBeneficiary(
    List<BeneficiaryEntityResponse> beneficiaries,
    String normalizedPhone,
  ) {
    if (beneficiaries.any(
      (item) => UaeMobileNumber.normalize(item.phoneNumber) == normalizedPhone,
    )) {
      showToastError(title: 'This mobile number is already a beneficiary.');
      return false;
    }
    if (beneficiaries.length >= TopUpLimits.maximumActiveBeneficiaries) {
      showToastError(
        title:
            'You can have up to ${TopUpLimits.maximumActiveBeneficiaries} active beneficiaries.',
      );
      return false;
    }
    return true;
  }
}
