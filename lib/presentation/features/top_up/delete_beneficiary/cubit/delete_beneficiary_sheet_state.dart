part of 'delete_beneficiary_sheet_cubit.dart';

@freezed
abstract class DeleteBeneficiarySheetState with _$DeleteBeneficiarySheetState {
  const factory DeleteBeneficiarySheetState({@Default(false) bool isLoading}) =
      _DeleteBeneficiarySheetState;
}
