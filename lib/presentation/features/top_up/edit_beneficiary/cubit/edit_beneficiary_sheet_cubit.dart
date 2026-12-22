import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/edit_beneficiary_entity_request.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/edit_beneficiary_usecase.dart';
import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'edit_beneficiary_sheet_cubit.freezed.dart';
part 'edit_beneficiary_sheet_state.dart';

@injectable
class EditBeneficiarySheetCubit extends BaseCubit<EditBeneficiarySheetState> {
  EditBeneficiarySheetCubit(this._editBeneficiary)
    : super(const EditBeneficiarySheetState());

  final EditBeneficiaryUsecase _editBeneficiary;
  final formKey = GlobalKey<FormState>();
  final nicknameController = TextEditingController();

  Future<BeneficiaryEntityResponse?> save(String beneficiaryId) async {
    if (state.isLoading || formKey.currentState?.validate() != true) {
      return null;
    }

    emit(state.copyWith(isLoading: true));
    showLoading();
    final result = await _editBeneficiary(
      EditBeneficiaryEntityRequest(
        beneficiaryId: beneficiaryId,
        nickname: nicknameController.text.trim(),
      ),
    );
    final beneficiary = result.when(
      success: (response) {
        showToastSuccess(title: 'Beneficiary updated.');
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
    return super.close();
  }
}
