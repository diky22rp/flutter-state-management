import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/features/home/provider/home_notifier.dart';

class DecrementButton extends ConsumerWidget {
  const DecrementButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(homeProvider.notifier);

    return FilledButton.tonal(
      onPressed: notifier.decrement,
      child: Text('Decrement'),
    );
  }
}
