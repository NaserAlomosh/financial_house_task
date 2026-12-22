part of '../top_up_view.dart';

class _BeneficiaryList extends StatelessWidget {
  const _BeneficiaryList({
    required this.beneficiaries,
    required this.canEdit,
    required this.onAdd,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
  });

  final List<BeneficiaryEntityResponse> beneficiaries;
  final bool canEdit;
  final VoidCallback onAdd;
  final ValueChanged<BeneficiaryEntityResponse> onSelect;
  final ValueChanged<BeneficiaryEntityResponse> onEdit;
  final ValueChanged<BeneficiaryEntityResponse> onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Beneficiaries',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '${beneficiaries.length} of ${TopUpLimits.maximumActiveBeneficiaries} added',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
              ],
            ),
            FilledButton.tonalIcon(
              style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed:
                  canEdit &&
                      beneficiaries.length <
                          TopUpLimits.maximumActiveBeneficiaries
                  ? onAdd
                  : null,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (beneficiaries.isEmpty)
          Material(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Text('Add a UAE mobile number to make your first top-up.'),
            ),
          ),
        for (final beneficiary in beneficiaries)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: colors.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: const Icon(Icons.phone_iphone_rounded, size: 20),
                ),
                title: Text(
                  beneficiary.nickname,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(beneficiary.phoneNumber),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Edit ${beneficiary.nickname}',
                      onPressed: canEdit ? () => onEdit(beneficiary) : null,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Delete ${beneficiary.nickname}',
                      onPressed: canEdit ? () => onDelete(beneficiary) : null,
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
                  ],
                ),
                onTap: canEdit ? () => onSelect(beneficiary) : null,
              ),
            ),
          ),
      ],
    );
  }
}
