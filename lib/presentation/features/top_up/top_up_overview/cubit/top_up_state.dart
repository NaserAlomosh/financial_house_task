part of 'top_up_cubit.dart';

@freezed
abstract class TopUpState with _$TopUpState {
  const factory TopUpState({
    @Default(false) bool isLoading,
    WalletEntityResponse? wallet,
    @Default([]) List<BeneficiaryEntityResponse> beneficiaries,
    AppError? appError,
  }) = _TopUpState;
}
