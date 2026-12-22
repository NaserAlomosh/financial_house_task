import 'dart:async';

import 'package:financial_house_task/domain/base/error/app_error.dart';
import 'package:financial_house_task/presentation/core/helper/focus_manager/focus_manager_helper.dart';
import 'package:financial_house_task/presentation/core/widgets/loading/app_loading.dart';
import 'package:financial_house_task/presentation/core/widgets/toast/app_toast.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseCubit<S> extends Cubit<S> {
  BaseCubit(super.initialState) {
    unawaited(init());
  }

  LoadingHandle? _manualLoading;
  final _operations = <LoadingHandle>{};

  bool get isLoading =>
      (_manualLoading?.isActive ?? false) ||
      _operations.any((handle) => handle.isActive);

  Future<void> init() async {}

  void showLoading({
    bool dismissKeyboard = true,
    bool barrierDismissible = false,
  }) {
    if (isClosed || (_manualLoading?.isActive ?? false)) return;

    if (dismissKeyboard) {
      FocusManagerHelper.unfocus();
    }
    _manualLoading = LoadingManager.show(
      barrierDismissible: barrierDismissible,
    );
  }

  void hideLoading() {
    _manualLoading?.close();
    _manualLoading = null;
  }

  void showToastError({
    AppError? error,
    String? title,
    bool closeLoading = true,
  }) {
    if (closeLoading) {
      hideLoading();
    }

    final message = title ?? error?.message;

    AppToast.error(description: message ?? '');
  }

  void showToastSuccess({String? title, bool closeLoading = true}) {
    if (closeLoading) {
      hideLoading();
    }

    AppToast.success(description: title ?? '');
  }

  @override
  void emit(S state, {bool withoutCloseLoading = false}) {
    if (isClosed) return;

    if (!withoutCloseLoading) {
      hideLoading();
    }

    super.emit(state);
  }


  Future<T> runWithLoading<T>(
    FutureOr<T> Function() operation, {
    bool dismissKeyboard = true,
    bool barrierDismissible = false,
  }) async {
    if (isClosed) {
      throw StateError('Cannot start an operation on a closed cubit.');
    }
    if (dismissKeyboard) {
      FocusManagerHelper.unfocus();
    }

    final handle = LoadingManager.show(barrierDismissible: barrierDismissible);
    _operations.add(handle);
    try {
      return await operation();
    } finally {
      _operations.remove(handle);
      handle.close();
    }
  }

  @override
  Future<void> close() {
    hideLoading();
    for (final handle in _operations) {
      handle.close();
    }
    _operations.clear();
    return super.close();
  }
}
