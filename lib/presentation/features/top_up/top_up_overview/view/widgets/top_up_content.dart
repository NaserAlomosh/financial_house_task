part of '../top_up_view.dart';

class _TopUpContent extends StatelessWidget {
  const _TopUpContent({
    required this.onRefresh,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onTopUp,
  });

  final Future<void> Function() onRefresh;
  final VoidCallback onAdd;
  final ValueChanged<BeneficiaryEntityResponse> onEdit;
  final ValueChanged<BeneficiaryEntityResponse> onDelete;
  final void Function(BeneficiaryEntityResponse, WalletEntityResponse) onTopUp;

  bool _showsInitialLoading(TopUpState state) =>
      state.wallet == null && state.appError == null;

  bool _canEditBeneficiaries(TopUpState state) =>
      state.appError == null && !state.isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return SafeArea(
      child: RefreshIndicator.noSpinner(
        onRefresh: onRefresh,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Financial House',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        BlocBuilder<TopUpCubit, TopUpState>(
                          buildWhen: (previous, current) =>
                              previous.isLoading != current.isLoading,
                          builder: (context, state) => IconButton.filledTonal(
                            onPressed: state.isLoading ? null : onRefresh,
                            tooltip: 'Refresh wallet',
                            icon: const Icon(Icons.refresh_rounded),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Semantics(
                      header: true,
                      child: Text(
                        'Mobile top-up',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -.9,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<TopUpCubit, TopUpState>(
                      buildWhen: (previous, current) =>
                          previous.appError != current.appError ||
                          (previous.wallet == null) !=
                              (current.wallet == null) ||
                          (current.appError != null &&
                              previous.isLoading != current.isLoading),
                      builder: (context, state) {
                        final error = state.appError;
                        final hasWallet = state.wallet != null;
                        if (error == null) {
                          return const SizedBox.shrink();
                        }
                        return _WalletLoadError(
                          message: error.message,
                          hasWallet: hasWallet,
                          onRetry: state.isLoading ? null : onRefresh,
                        );
                      },
                    ),
                    BlocBuilder<TopUpCubit, TopUpState>(
                      buildWhen: (previous, current) =>
                          _showsInitialLoading(previous) !=
                          _showsInitialLoading(current),
                      builder: (context, state) => _showsInitialLoading(state)
                          ? const _InitialWalletLoading()
                          : const SizedBox.shrink(),
                    ),
                    BlocBuilder<TopUpCubit, TopUpState>(
                      buildWhen: (previous, current) =>
                          previous.wallet?.balanceFils !=
                              current.wallet?.balanceFils ||
                          previous.wallet?.isVerified !=
                              current.wallet?.isVerified,
                      builder: (context, state) {
                        final wallet = state.wallet;
                        if (wallet == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 28),
                          child: _WalletCard(wallet: wallet),
                        );
                      },
                    ),
                    BlocBuilder<TopUpCubit, TopUpState>(
                      buildWhen: (previous, current) =>
                          (previous.wallet == null) !=
                              (current.wallet == null) ||
                          _canEditBeneficiaries(previous) !=
                              _canEditBeneficiaries(current) ||
                          !listEquals(
                            previous.beneficiaries,
                            current.beneficiaries,
                          ),
                      builder: (context, state) {
                        if (state.wallet == null) {
                          return const SizedBox.shrink();
                        }
                        return _BeneficiaryList(
                          beneficiaries: state.beneficiaries,
                          canEdit: _canEditBeneficiaries(state),
                          onAdd: onAdd,
                          onEdit: onEdit,
                          onDelete: onDelete,
                          onSelect: (beneficiary) {
                            final wallet = context
                                .read<TopUpCubit>()
                                .state
                                .wallet;
                            if (wallet != null) {
                              onTopUp(beneficiary, wallet);
                            }
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
