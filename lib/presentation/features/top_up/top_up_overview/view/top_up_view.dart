import 'package:financial_house_task/domain/constants/top_up_limits.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/utils/formatters/aed_formatter.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/beneficiary_validation.dart';
import 'package:financial_house_task/presentation/core/base/view/base_view.dart';
import 'package:financial_house_task/presentation/features/top_up/top_up_overview/cubit/top_up_cubit.dart';
import 'package:financial_house_task/presentation/features/top_up/add_beneficiary/cubit/add_beneficiary_sheet_cubit.dart';
import 'package:financial_house_task/presentation/features/top_up/delete_beneficiary/cubit/delete_beneficiary_sheet_cubit.dart';
import 'package:financial_house_task/presentation/features/top_up/submit_top_up/cubit/submit_top_up_sheet_cubit.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/top_up_validation.dart';
import 'package:financial_house_task/presentation/features/top_up/edit_beneficiary/cubit/edit_beneficiary_sheet_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part '../../add_beneficiary/view/add_beneficiary_sheet.dart';
part 'widgets/beneficiary_list.dart';
part '../../delete_beneficiary/view/delete_beneficiary_sheet.dart';
part '../../edit_beneficiary/view/edit_beneficiary_sheet.dart';
part 'widgets/initial_wallet_loading.dart';
part 'widgets/top_up_action_sheet.dart';
part 'widgets/top_up_content.dart';
part 'widgets/wallet_load_error.dart';
part '../../submit_top_up/view/top_up_sheet.dart';
part 'widgets/wallet_card.dart';

class TopUpView extends BaseView<TopUpCubit, TopUpState> {
  const TopUpView({super.key});

  @override
  bool get enableExitConfirmation => false;

  @override
  TopUpCubit createCubit(BuildContext context) {
    final cubit = super.createCubit(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => cubit.load());
    return cubit;
  }

  @override
  Widget buildContent(BuildContext context, TopUpCubit cubit) {
    return _TopUpContent(
      onRefresh: cubit.refresh,
      onAdd: () async {
        final added = await _AddBeneficiarySheet.show(
          context: context,
          beneficiaries: cubit.state.beneficiaries,
        );
        if (added != null) {
          cubit.updateBeneficiaries([...cubit.state.beneficiaries, added]);
        }
      },
      onEdit: (beneficiary) async {
        final updated = await _EditBeneficiarySheet.show(
          context: context,
          beneficiary: beneficiary,
        );
        if (updated != null) cubit.replaceBeneficiary(updated);
      },
      onDelete: (beneficiary) async {
        final deleted = await _DeleteBeneficiarySheet.show(
          context: context,
          beneficiary: beneficiary,
        );
        if (deleted == true) cubit.removeBeneficiary(beneficiary.id);
      },
      onTopUp: (beneficiary, wallet) async {
        final result = await _TopUpSheet.show(
          context: context,
          beneficiary: beneficiary,
          wallet: wallet,
        );
        if (result case (final wallet, final beneficiaries)) {
          cubit.updateWallet(wallet, beneficiaries);
        }
      },
    );
  }
}
