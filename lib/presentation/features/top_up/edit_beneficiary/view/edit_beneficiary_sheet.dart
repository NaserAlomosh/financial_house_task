part of '../../top_up_overview/view/top_up_view.dart';

class _EditBeneficiarySheet
    extends BaseView<EditBeneficiarySheetCubit, EditBeneficiarySheetState> {
  const _EditBeneficiarySheet({
    required this.scrollController,
    required this.beneficiary,
  });

  static Future<BeneficiaryEntityResponse?> show({
    required BuildContext context,
    required BeneficiaryEntityResponse beneficiary,
  }) => showCupertinoSheet<BeneficiaryEntityResponse>(
    context: context,
    topGap: .24,
    scrollableBuilder: (_, scrollController) => _EditBeneficiarySheet(
      scrollController: scrollController,
      beneficiary: beneficiary,
    ),
  );

  final ScrollController scrollController;
  final BeneficiaryEntityResponse beneficiary;

  @override
  bool get useScaffold => false;

  @override
  bool get enableExitConfirmation => false;

  @override
  bool get dismissKeyboardOnTap => false;

  @override
  EditBeneficiarySheetCubit createCubit(BuildContext context) {
    final cubit = super.createCubit(context);
    cubit.nicknameController.text = beneficiary.nickname;
    return cubit;
  }

  @override
  Widget buildContent(BuildContext context, EditBeneficiarySheetCubit cubit) {
    return _ActionSheet(
      scrollController: scrollController,
      title: 'Edit beneficiary',
      child: Form(
        key: cubit.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(beneficiary.phoneNumber),
            const SizedBox(height: 16),
            TextFormField(
              controller: cubit.nicknameController,
              decoration: const InputDecoration(labelText: 'Nickname'),
              maxLength: TopUpLimits.maximumNicknameLength,
              textCapitalization: TextCapitalization.words,
              validator: BeneficiaryValidation.nickname,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () async {
                final updated = await cubit.save(beneficiary.id);
                if (updated != null &&
                    context.mounted &&
                    ModalRoute.of(context)?.isCurrent == true) {
                  Navigator.of(context).pop(updated);
                }
              },
              child: const Text('Save nickname'),
            ),
          ],
        ),
      ),
    );
  }
}
