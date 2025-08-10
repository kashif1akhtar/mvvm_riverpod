import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_pop/viewmodels/counter_viewmodel.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the StreamProvider
    final counterAsync = ref.watch(counterStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod MVVM Stream Counter')),
      body: Center(
        child: counterAsync.when(
          data: (counterModel) => Text(
            'Count: ${counterModel.count}',
            style: const TextStyle(fontSize: 24),
          ),
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => Text('Error: $error'),
        ),
      ),
    );
  }
}