part of '../../top_up_overview/view/top_up_view.dart';

class _TopUpSheet
    extends BaseView<SubmitTopUpSheetCubit, SubmitTopUpSheetState> {
  const _TopUpSheet({
    required this.scrollController,
    required this.beneficiary,
    required this.wallet,
  });

  static Future<(WalletEntityResponse, List<BeneficiaryEntityResponse>)?> show({
    required BuildContext context,
    required BeneficiaryEntityResponse beneficiary,
    required WalletEntityResponse wallet,
  }) =>
      showCupertinoSheet<
        (WalletEntityResponse, List<BeneficiaryEntityResponse>)
      >(
        context: context,
        topGap: .14,
        scrollableBuilder: (_, scrollController) => _TopUpSheet(
          scrollController: scrollController,
          beneficiary: beneficiary,
          wallet: wallet,
        ),
      );

  final BeneficiaryEntityResponse beneficiary;
  final WalletEntityResponse wallet;
  final ScrollController scrollController;

  @override
  bool get useScaffold => false;

  @override
  bool get enableExitConfirmation => false;

  @override
  bool get dismissKeyboardOnTap => false;

  @override
  Widget buildContent(BuildContext context, SubmitTopUpSheetCubit cubit) {
    final remaining = TopUpValidation.monthlyRemaining(
      wallet: wallet,
      beneficiaryId: beneficiary.id,
      now: DateTime.now(),
    );
    return _ActionSheet(
      scrollController: scrollController,
      title: 'Top up ${beneficiary.nickname}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            beneficiary.phoneNumber,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: cubit.amountController,
            readOnly: true,
            canRequestFocus: false,
            decoration: const InputDecoration(
              labelText: 'Amount',
              hintText: 'Select an amount below',
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Choose an amount',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          BlocBuilder<SubmitTopUpSheetCubit, SubmitTopUpSheetState>(
            buildWhen: (previous, current) =>
                previous.selectedAmountFils != current.selectedAmountFils,
            builder: (context, state) => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in wallet.options)
                  ChoiceChip(
                    label: Text(aed(option)),
                    selected: state.selectedAmountFils == option,
                    onSelected: TopUpValidation.canAfford(wallet, option)
                        ? (_) => cubit.selectTopUpAmount(option)
                        : null,
                  ),
              ],
            ),
          ),
          if (wallet.options.any(
            (amount) => !TopUpValidation.canAfford(wallet, amount),
          ))
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Your balance must cover the amount and fee.'),
            ),
          const SizedBox(height: 16),
          Text(
            'This month · UAE time',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text('This beneficiary remaining: ${aed(remaining.beneficiaryFils)}'),
          Text('All beneficiaries remaining: ${aed(remaining.totalFils)}'),
          const SizedBox(height: 16),
          BlocBuilder<SubmitTopUpSheetCubit, SubmitTopUpSheetState>(
            buildWhen: (previous, current) =>
                previous.selectedAmountFils != current.selectedAmountFils,
            builder: (context, state) => _TopUpSummary(
              fee: wallet.feeFils,
              amount: state.selectedAmountFils,
            ),
          ),
          const SizedBox(height: 16),
          BlocBuilder<SubmitTopUpSheetCubit, SubmitTopUpSheetState>(
            buildWhen: (previous, current) =>
                (previous.selectedAmountFils == null) !=
                (current.selectedAmountFils == null),
            builder: (context, state) => SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(48, 52)),
                onPressed: state.selectedAmountFils == null
                    ? null
                    : () async {
                        final result = await cubit.topUp(beneficiary.id);
                        if (result != null &&
                            context.mounted &&
                            ModalRoute.of(context)?.isCurrent == true) {
                          Navigator.of(context).pop(result);
                        }
                      },
                child: const Text('Confirm top-up'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopUpSummary extends StatelessWidget {
  const _TopUpSummary({required this.fee, required this.amount});

  final int fee;
  final int? amount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = amount;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Fee  ${aed(fee)}', style: theme.textTheme.bodyMedium),
            if (selected != null) ...[
              const SizedBox(height: 8),
              Text(
                'Total  ${aed(selected + fee)}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
