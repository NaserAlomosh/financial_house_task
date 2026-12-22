import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/error/app_error.dart';
import 'package:financial_house_task/domain/base/usecase/no_params.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/get_wallet_usecase.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/get_beneficiaries_usecase.dart';
import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'top_up_cubit.freezed.dart';
part 'top_up_state.dart';

@injectable
class TopUpCubit extends BaseCubit<TopUpState> {
  TopUpCubit(this._getWallet, this._getBeneficiaries)
    : super(const TopUpState());

  final GetWalletUsecase _getWallet;
  final GetBeneficiariesUsecase _getBeneficiaries;

  Future<void> load() => _loadWallet(showOverlay: false);

  Future<void> refresh() => _loadWallet(showOverlay: true);

  Future<void> _loadWallet({required bool showOverlay}) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true));
    if (showOverlay) showLoading(dismissKeyboard: false);
    final result = await _fetchWallet();

    result.when(
      success: _showWallet,
      failure: (error) => emit(state.copyWith(appError: error)),
    );
    emit(state.copyWith(isLoading: false));
  }

  void updateBeneficiaries(List<BeneficiaryEntityResponse> beneficiaries) {
    emit(state.copyWith(beneficiaries: beneficiaries));
  }

  void replaceBeneficiary(BeneficiaryEntityResponse updated) {
    updateBeneficiaries([
      for (final item in state.beneficiaries)
        if (item.id == updated.id) updated else item,
    ]);
  }

  void removeBeneficiary(String beneficiaryId) {
    updateBeneficiaries(
      state.beneficiaries.where((item) => item.id != beneficiaryId).toList(),
    );
  }

  void updateWallet(
    WalletEntityResponse wallet,
    List<BeneficiaryEntityResponse> beneficiaries,
  ) {
    _showWallet((wallet, beneficiaries));
  }

  Future<ApiResult<(WalletEntityResponse, List<BeneficiaryEntityResponse>)>>
  _fetchWallet() async {
    final (wallet, beneficiaries) = await (
      _getWallet(const NoParams()),
      _getBeneficiaries(const NoParams()),
    ).wait;
    return wallet.when(
      success: (wallet) => beneficiaries.when(
        success: (beneficiaries) =>
            ApiResult.success((wallet.content, beneficiaries.content)),
        failure: ApiResult.failure,
      ),
      failure: ApiResult.failure,
    );
  }

  void _showWallet(
    (WalletEntityResponse, List<BeneficiaryEntityResponse>) data,
  ) {
    final (wallet, beneficiaries) = data;
    emit(
      state.copyWith(
        wallet: wallet,
        beneficiaries: beneficiaries,
        appError: null,
      ),
    );
  }
}
