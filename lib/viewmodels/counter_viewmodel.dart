import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/counter_model.dart';

// Define a StateNotifier for the ViewModel
class CounterViewModel extends StateNotifier<CounterModel> {
  CounterViewModel() : super(CounterModel(0));

  // Create a stream of CounterModel
  Stream<CounterModel> getCounterStream() {
    return Stream.periodic(const Duration(seconds: 1), (count) {
      state = CounterModel(count + 1);
      return state;
    });
  }
}

// Define the StreamProvider
final counterStreamProvider = StreamProvider<CounterModel>((ref) {
  final viewModel = ref.watch(counterViewModelProvider.notifier);
  return viewModel.getCounterStream();
});

// Define the StateNotifierProvider
final counterViewModelProvider = StateNotifierProvider<CounterViewModel, CounterModel>(
      (ref) => CounterViewModel(),
);