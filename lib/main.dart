import 'package:financial_house_task/data/di/injection.dart';
import 'package:financial_house_task/presentation/features/app/app.dart';
import 'package:flutter/material.dart';

export 'package:financial_house_task/presentation/features/app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}
