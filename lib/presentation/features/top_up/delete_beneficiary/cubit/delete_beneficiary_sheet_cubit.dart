import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/delete_beneficiary_entity_request.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/delete_beneficiary_usecase.dart';
import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'delete_beneficiary_sheet_cubit.freezed.dart';
part 'delete_beneficiary_sheet_state.dart';

@injectable
class DeleteBeneficiarySheetCubit
    extends BaseCubit<DeleteBeneficiarySheetState> {
  DeleteBeneficiarySheetCubit(this._deleteBeneficiary)
    : super(const DeleteBeneficiarySheetState());

  final DeleteBeneficiaryUsecase _deleteBeneficiary;

  Future<bool> deleteBeneficiary(String beneficiaryId) async {
    if (state.isLoading) return false;

    emit(state.copyWith(isLoading: true));
    showLoading();
    final result = await _deleteBeneficiary(
      DeleteBeneficiaryEntityRequest(beneficiaryId: beneficiaryId),
    );

    final succeeded = result.when(
      success: (_) {
        showToastSuccess(title: 'Beneficiary deleted.');
        return true;
      },
      failure: (error) {
        showToastError(error: error);
        return false;
      },
    );
    emit(state.copyWith(isLoading: false));
    return succeeded;
  }
}
