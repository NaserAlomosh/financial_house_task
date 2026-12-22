part of '../top_up_view.dart';

class _WalletCard extends StatelessWidget {
  const _WalletCard({required this.wallet});

  final WalletEntityResponse wallet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const outline = Color(0x42FFFFFF);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF111E39), Color(0xFF25447A)],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: outline),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Text(
                      wallet.isVerified
                          ? 'Verified account'
                          : 'Unverified account',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: const Color(0xFFE6EEFF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Available balance',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFFD4E1FA),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              aed(wallet.balanceFils),
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                letterSpacing: -.7,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
