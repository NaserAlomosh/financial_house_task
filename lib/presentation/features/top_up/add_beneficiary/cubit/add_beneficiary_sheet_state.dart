part of 'add_beneficiary_sheet_cubit.dart';

@freezed
abstract class AddBeneficiarySheetState with _$AddBeneficiarySheetState {
  const factory AddBeneficiarySheetState({@Default(false) bool isLoading}) =
      _AddBeneficiarySheetState;
}
