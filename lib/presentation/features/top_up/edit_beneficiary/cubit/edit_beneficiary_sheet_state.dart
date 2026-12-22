part of 'edit_beneficiary_sheet_cubit.dart';

@freezed
abstract class EditBeneficiarySheetState with _$EditBeneficiarySheetState {
  const factory EditBeneficiarySheetState({@Default(false) bool isLoading}) =
      _EditBeneficiarySheetState;
}
