import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider
final homeProvider = NotifierProvider.autoDispose<HomeNotifier, int>(
  () => HomeNotifier(),
);

// Notifier
class HomeNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increment() {
    state = state + 1;
  }

  void decrement() {
    if (state > 0) {
      state = state - 1;
    }
  }
}
