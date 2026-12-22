part of '../top_up_view.dart';

class _WalletLoadError extends StatelessWidget {
  const _WalletLoadError({
    required this.message,
    required this.hasWallet,
    required this.onRetry,
  });

  final String message;
  final bool hasWallet;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(message, style: TextStyle(color: colors.onErrorContainer)),
              if (hasWallet)
                Text(
                  'Showing last loaded data.',
                  style: TextStyle(color: colors.onErrorContainer),
                ),
              TextButton(onPressed: onRetry, child: const Text('Try again')),
            ],
          ),
        ),
      ),
    );
  }
}
