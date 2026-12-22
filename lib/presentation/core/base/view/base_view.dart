import 'package:financial_house_task/presentation/core/base/cubit/base_cubit.dart';
import 'package:financial_house_task/presentation/core/helper/focus_manager/focus_manager_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

abstract class BasePage<C extends BaseCubit<S>, S> extends StatelessWidget {
  const BasePage({super.key});

  C createCubit(BuildContext context) => GetIt.I<C>();

  Widget buildPage(BuildContext context, C cubit);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<C>(
      create: createCubit,
      child: Builder(
        builder: (context) {
          return buildPage(context, context.read<C>());
        },
      ),
    );
  }
}

abstract class BaseView<C extends BaseCubit<S>, S> extends BasePage<C, S> {
  const BaseView({super.key});

  Widget buildContent(BuildContext context, C cubit);

  PreferredSizeWidget? buildAppBar(BuildContext context, C cubit) {
    return null;
  }

  Widget? buildFloatingActionButton(BuildContext context, C cubit) {
    return null;
  }

  Widget? buildBottomNavigationBar(BuildContext context, C cubit) {
    return null;
  }

  Widget? buildDrawer(BuildContext context, C cubit) {
    return null;
  }

  Widget? buildEndDrawer(BuildContext context, C cubit) {
    return null;
  }

  Widget? buildBottomSheet(BuildContext context, C cubit) {
    return null;
  }

  Color? buildBackgroundColor(BuildContext context, C cubit) {
    return Theme.of(context).scaffoldBackgroundColor;
  }

  bool get useScaffold => true;

  bool get useSafeArea => false;

  bool get dismissKeyboardOnTap => true;

  bool get extendBodyBehindAppBar => false;

  bool? get resizeToAvoidBottomInset => null;

  bool get enableExitConfirmation => true;

  bool isFirstRoute(BuildContext context) {
    return ModalRoute.of(context)?.isFirst ?? false;
  }

  bool canPop(BuildContext context, C cubit) {
    if (!enableExitConfirmation) return true;

    return !isFirstRoute(context);
  }

  /// Called when the user attempts to navigate back.
  void onPopInvoked(
    BuildContext context,
    C cubit,
    bool didPop,
    Object? result,
  ) {}

  void onOutsideTap(BuildContext context, C cubit) {}

  /// Handles back navigation.
  Future<void> handleBackNavigation(
    BuildContext context,
    C cubit,
    bool didPop,
    Object? result,
  ) async {
    onPopInvoked(context, cubit, didPop, result);

    if (didPop || !context.mounted) return;

    if (!enableExitConfirmation) return;

    final route = ModalRoute.of(context);

    // Only show exit confirmation on the first active route.
    if (route?.isFirst != true || route?.isCurrent != true) {
      return;
    }

    await showExitConfirmation(context);
  }

  /// Displays the application exit confirmation bottom sheet.
  Future<void> showExitConfirmation(BuildContext context) async {
    final localization = MaterialLocalizations.of(context);
    final theme = Theme.of(context);

    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.exit_to_app_rounded, size: 48),

              const SizedBox(height: 16),

              Text(
                'Exit application?',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),

              const SizedBox(height: 12),

              Text(
                'Are you sure you want to exit?',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),

              const SizedBox(height: 24),

              FilledButton(
                onPressed: SystemNavigator.pop,
                child: const Text('Exit'),
              ),

              const SizedBox(height: 12),

              OutlinedButton(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                },
                child: Text(localization.cancelButtonLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget buildPage(BuildContext context, C cubit) {
    Widget content = buildContent(context, cubit);

    if (useSafeArea) {
      content = SafeArea(child: content);
    }

    if (useScaffold) {
      content = Scaffold(
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        appBar: buildAppBar(context, cubit),
        body: content,
        floatingActionButton: buildFloatingActionButton(context, cubit),
        bottomNavigationBar: buildBottomNavigationBar(context, cubit),
        drawer: buildDrawer(context, cubit),
        endDrawer: buildEndDrawer(context, cubit),
        bottomSheet: buildBottomSheet(context, cubit),
        backgroundColor: buildBackgroundColor(context, cubit),
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      );
    }

    if (dismissKeyboardOnTap) {
      content = GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusManagerHelper.unfocus();
          onOutsideTap(context, cubit);
        },
        child: content,
      );
    }

    return PopScope<Object?>(
      canPop: canPop(context, cubit),
      onPopInvokedWithResult: (didPop, result) async {
        await handleBackNavigation(context, cubit, didPop, result);
      },
      child: content,
    );
  }
}
