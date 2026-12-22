import 'package:financial_house_task/presentation/features/top_up/top_up_overview/view/top_up_view.dart';
import 'package:financial_house_task/presentation/core/theme/app_theme.dart';
import 'package:financial_house_task/presentation/core/widgets/loading/app_loading.dart';
import 'package:financial_house_task/presentation/core/widgets/toast/app_toast.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Financial House',
      theme: const AppTheme().themeData,
      builder: (context, child) => AppLoading(child: child!),
      scaffoldMessengerKey: AppToast.messengerKey,
      home: const TopUpView(),
    );
  }
}
