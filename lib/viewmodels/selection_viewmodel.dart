import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectionViewModel extends StateNotifier<SelectionState> {
  SelectionViewModel() : super(SelectionState.initial());

  void navigateToPizza() {
    state = state.copyWith(selectedOption: MenuOption.pizza);
  }

  void navigateToShakes() {
    state = state.copyWith(selectedOption: MenuOption.shakes);
  }

  void reset() {
    state = state.copyWith(selectedOption: MenuOption.none);
  }
}

enum MenuOption { none, pizza, shakes }

class SelectionState {
  final MenuOption selectedOption;

  SelectionState({
    required this.selectedOption,
  });

  factory SelectionState.initial() {
    return SelectionState(selectedOption: MenuOption.none);
  }

  SelectionState copyWith({
    MenuOption? selectedOption,
  }) {
    return SelectionState(
      selectedOption: selectedOption ?? this.selectedOption,
    );
  }
}

final selectionViewModelProvider =
    StateNotifierProvider<SelectionViewModel, SelectionState>((ref) {
  return SelectionViewModel();
});

