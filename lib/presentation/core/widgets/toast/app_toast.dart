import 'package:flutter/material.dart';

class AppToast {
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static void error({required String description}) {
    final context = messengerKey.currentContext;
    if (context == null) return;

    final colors = Theme.of(context).colorScheme;
    messengerKey.currentState?.showSnackBar(
      SnackBar(
        backgroundColor: colors.errorContainer,
        content: Text(
          description,
          style: TextStyle(color: colors.onErrorContainer),
        ),
      ),
    );
  }

  static void success({required String description}) {
    messengerKey.currentState?.showSnackBar(
      SnackBar(content: Text(description)),
    );
  }
}
