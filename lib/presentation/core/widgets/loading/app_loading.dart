import 'package:flutter/material.dart';

class LoadingHandle {
  LoadingHandle._(this.barrierDismissible);

  final bool barrierDismissible;

  bool get isActive => LoadingManager._requests.value.contains(this);

  void close() => LoadingManager._remove({this});
}

class LoadingManager {
  LoadingManager._();

  static final _requests = ValueNotifier<Set<LoadingHandle>>({});

  static LoadingHandle show({required bool barrierDismissible}) {
    final handle = LoadingHandle._(barrierDismissible);
    _requests.value = {..._requests.value, handle};
    return handle;
  }

  static void _remove(Set<LoadingHandle> handles) {
    if (!_requests.value.any(handles.contains)) return;

    _requests.value = _requests.value.difference(handles);
  }
}

class AppLoading extends StatelessWidget {
  const AppLoading({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<LoadingHandle>>(
      valueListenable: LoadingManager._requests,
      child: child,
      builder: (context, requests, child) {
        // Keep the navigator mounted as loading starts and stops.
        final snapshot = requests;
        final dismissible =
            snapshot.isNotEmpty &&
            snapshot.every((request) => request.barrierDismissible);
        return Stack(
          fit: StackFit.expand,
          children: [
            ExcludeFocus(excluding: snapshot.isNotEmpty, child: child!),
            if (snapshot.isNotEmpty) ...[
              ModalBarrier(
                color: Colors.black54,
                dismissible: dismissible,
                onDismiss: dismissible
                    ? () => LoadingManager._remove(snapshot)
                    : null,
                semanticsLabel: MaterialLocalizations.of(
                  context,
                ).modalBarrierDismissLabel,
              ),
              const Center(child: CircularProgressIndicator()),
            ],
          ],
        );
      },
    );
  }
}
