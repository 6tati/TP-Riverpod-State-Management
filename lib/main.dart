import 'package:flutter/material.dart';
import 'application/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterPage());
  }
}

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterProvider);
    return Scaffold(
      body: Center(child: Text("Counter value = $counterState",
      style: TextStyle(fontSize: 23),
      )
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton.small(onPressed: () {
            ref.read(counterProvider.notifier).decrement();
          }, child: Icon(Icons.remove)),
          FloatingActionButton.small(onPressed: () {
            ref.read(counterProvider.notifier).increment();
          }, child: Icon(Icons.add)),
          FloatingActionButton.small(onPressed: () {
            ref.invalidate(counterProvider);
          }, child: Icon(Icons.refresh)),
        ],
      ),
    );
  }
}
