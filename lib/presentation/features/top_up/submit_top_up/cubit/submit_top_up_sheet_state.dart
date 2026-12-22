part of 'submit_top_up_sheet_cubit.dart';

@freezed
abstract class SubmitTopUpSheetState with _$SubmitTopUpSheetState {
  const factory SubmitTopUpSheetState({
    @Default(false) bool isLoading,
    int? selectedAmountFils,
  }) = _SubmitTopUpSheetState;
}
