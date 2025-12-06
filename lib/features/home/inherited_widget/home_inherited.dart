import 'package:flutter/material.dart';

class HomeInherited extends InheritedWidget {
  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const HomeInherited({
    super.key,
    required this.counter,
    required this.onIncrement,
    required this.onDecrement,
    required super.child,
  });

  @override
  bool updateShouldNotify(HomeInherited oldWidget) {
    return counter != oldWidget.counter;
  }
}
