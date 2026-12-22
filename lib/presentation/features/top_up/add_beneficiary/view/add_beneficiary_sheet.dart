part of '../../top_up_overview/view/top_up_view.dart';

class _AddBeneficiarySheet
    extends BaseView<AddBeneficiarySheetCubit, AddBeneficiarySheetState> {
  const _AddBeneficiarySheet({
    required this.scrollController,
    required this.beneficiaries,
  });

  static Future<BeneficiaryEntityResponse?> show({
    required BuildContext context,
    required List<BeneficiaryEntityResponse> beneficiaries,
  }) => showCupertinoSheet<BeneficiaryEntityResponse>(
    context: context,
    topGap: .16,
    scrollableBuilder: (_, scrollController) => _AddBeneficiarySheet(
      scrollController: scrollController,
      beneficiaries: beneficiaries,
    ),
  );

  final ScrollController scrollController;
  final List<BeneficiaryEntityResponse> beneficiaries;

  @override
  bool get useScaffold => false;

  @override
  bool get enableExitConfirmation => false;

  @override
  bool get dismissKeyboardOnTap => false;

  @override
  Widget buildContent(BuildContext context, AddBeneficiarySheetCubit cubit) {
    return _ActionSheet(
      scrollController: scrollController,
      title: 'Add beneficiary',
      child: Form(
        key: cubit.beneficiaryFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Save a UAE mobile number for future top-ups.'),
            const SizedBox(height: 24),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              controller: cubit.nicknameController,
              decoration: const InputDecoration(labelText: 'Nickname'),
              maxLength: TopUpLimits.maximumNicknameLength,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              validator: BeneficiaryValidation.nickname,
            ),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              controller: cubit.phoneController,
              decoration: const InputDecoration(
                labelText: 'UAE mobile number',
                hintText: '+971 50 000 0000',
              ),
              keyboardType: TextInputType.phone,
              validator: BeneficiaryValidation.phoneNumber,
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(48, 52)),
              onPressed: () async {
                final added = await cubit.addBeneficiary(beneficiaries);
                if (added != null &&
                    context.mounted &&
                    ModalRoute.of(context)?.isCurrent == true) {
                  Navigator.of(context).pop(added);
                }
              },
              child: const Text('Add beneficiary'),
            ),
          ],
        ),
      ),
    );
  }
}
