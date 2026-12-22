import 'package:financial_house_task/presentation/core/base/theme/base_theme.dart';
import 'package:flutter/material.dart';

class AppTheme extends BaseTheme {
  const AppTheme();

  @override
  ThemeData get themeData => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF415B92)),
    scaffoldBackgroundColor: const Color(0xFFF3F6FB),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
