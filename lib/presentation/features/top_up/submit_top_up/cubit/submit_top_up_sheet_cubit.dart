import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/error/app_error.dart';
import 'package:financial_house_task/domain/base/usecase/no_params.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/get_wallet_usecase.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/get_beneficiaries_usecase.dart';
import 'package:financial_house_task/domain/usecase/remote/top_up/submit_top_up_usecase.dart';
import 'package:financial_house_task/domain/entity/remote/request/top_up/submit_top_up_entity_request.dart';
import 'package:financial_house_task/domain/utils/formatters/aed_formatter.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/top_up_validation.dart';
import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'submit_top_up_sheet_cubit.freezed.dart';
part 'submit_top_up_sheet_state.dart';

@injectable
class SubmitTopUpSheetCubit extends BaseCubit<SubmitTopUpSheetState> {
  SubmitTopUpSheetCubit(
    this._getWallet,
    this._getBeneficiaries,
    this._submitTopUp,
  ) : super(const SubmitTopUpSheetState());

  final GetWalletUsecase _getWallet;
  final GetBeneficiariesUsecase _getBeneficiaries;
  final SubmitTopUpUsecase _submitTopUp;

  final amountController = TextEditingController();

  void selectTopUpAmount(int amountFils) {
    amountController.text = aed(amountFils);
    emit(
      state.copyWith(selectedAmountFils: amountFils),
      withoutCloseLoading: true,
    );
  }

  Future<(WalletEntityResponse, List<BeneficiaryEntityResponse>)?> topUp(
    String beneficiaryId,
  ) async {
    final amount = state.selectedAmountFils;
    if (state.isLoading || amount == null) return null;
    emit(state.copyWith(isLoading: true));
    showLoading();
    final result = await _fetchWallet();

    final succeeded = await result.when(
      success: (data) async {
        final (wallet, beneficiaries) = data;
        if (!beneficiaries.any((item) => item.id == beneficiaryId)) {
          showToastError(title: 'This beneficiary is no longer active.');
          return null;
        }
        final now = DateTime.now().toUtc();
        final error = TopUpValidation.validate(
          wallet: wallet,
          beneficiaryId: beneficiaryId,
          amount: amount,
          now: now,
        );
        if (error != null) {
          showToastError(title: error);
          return null;
        }

        final updated = await _submitTopUp(
          SubmitTopUpEntityRequest(
            wallet: wallet,
            transaction: TopUpTransactionEntityResponse(
              beneficiaryId: beneficiaryId,
              amountFils: amount,
              feeFils: wallet.feeFils,
              createdAt: now,
            ),
          ),
        );

        return updated.when(
          success: (response) {
            showToastSuccess(title: 'Top-up completed.');
            return (response.content, beneficiaries);
          },
          failure: _showFailure,
        );
      },
      failure: (error) async => _showFailure(error),
    );
    emit(state.copyWith(isLoading: false));
    return succeeded;
  }

  @override
  Future<void> close() {
    amountController.dispose();
    return super.close();
  }

  Null _showFailure(AppError error) {
    showToastError(error: error);
    return null;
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
}
