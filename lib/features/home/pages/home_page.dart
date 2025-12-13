import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/features/home/provider/home_notifier.dart';
import 'package:flutter_state_management/features/home/widget/decrement_button.dart';
import 'package:flutter_state_management/features/home/widget/increment_button.dart';

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch untuk mem-baca value
    final counter = ref.watch(homeProvider);

    // read untuk memanggil method
    final notifier = ref.read(homeProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text('$counter', style: Theme.of(context).textTheme.headlineMedium),

            DecrementButton(),
            IncrementButton(),

            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/province');
              },
              child: const Text('Go To Province'),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: notifier.increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
