part of '../../top_up_overview/view/top_up_view.dart';

class _DeleteBeneficiarySheet
    extends BaseView<DeleteBeneficiarySheetCubit, DeleteBeneficiarySheetState> {
  const _DeleteBeneficiarySheet({
    required this.scrollController,
    required this.beneficiary,
  });

  static Future<bool?> show({
    required BuildContext context,
    required BeneficiaryEntityResponse beneficiary,
  }) => showCupertinoSheet<bool>(
    context: context,
    topGap: .45,
    scrollableBuilder: (_, scrollController) => _DeleteBeneficiarySheet(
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
  Widget buildContent(BuildContext context, DeleteBeneficiarySheetCubit cubit) {
    final colors = Theme.of(context).colorScheme;
    return _ActionSheet(
      scrollController: scrollController,
      title: 'Delete beneficiary',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Remove ${beneficiary.nickname} (${beneficiary.phoneNumber}) from your beneficiaries?',
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(
              minimumSize: const Size(48, 52),
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            onPressed: () async {
              final deleted = await cubit.deleteBeneficiary(beneficiary.id);
              if (deleted &&
                  context.mounted &&
                  ModalRoute.of(context)?.isCurrent == true) {
                Navigator.of(context).pop(true);
              }
            },
            child: const Text('Delete beneficiary'),
          ),
        ],
      ),
    );
  }
}
