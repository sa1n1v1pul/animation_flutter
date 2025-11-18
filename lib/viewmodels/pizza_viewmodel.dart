import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animation_flutter/models/pizza_model.dart';
import 'package:animation_flutter/services/pizza_service.dart';

class PizzaViewModel extends StateNotifier<PizzaState> {
  PizzaViewModel() : super(PizzaState.initial()) {
    _loadPizzas();
  }

  void _loadPizzas() {
    state = state.copyWith(
      pizzas: PizzaService.getPizzas(),
      pizzaSizes: PizzaService.getPizzaSizes(),
    );
  }

  void setSelectedSize(int size) {
    state = state.copyWith(selectedSize: size);
  }

  void setCurrentPizzaIndex(int index) {
    if (index >= 0 && index < state.pizzas.length) {
      state = state.copyWith(currentPizzaIndex: index);
    }
  }

  Pizza get currentPizza => state.pizzas[state.currentPizzaIndex];
  String get currentPrice => currentPizza.getPrice(state.selectedSize);
  String get currentDescription => currentPizza.getDescription(state.selectedSize);
  double get sizeScale {
    if (state.selectedSize == 0) return 0.85; // Small
    if (state.selectedSize == 1) return 1.0; // Medium
    return 1.15; // Large
  }
}

class PizzaState {
  final List<Pizza> pizzas;
  final List<String> pizzaSizes;
  final int selectedSize; // 0 = S, 1 = M, 2 = L
  final int currentPizzaIndex;

  PizzaState({
    required this.pizzas,
    required this.pizzaSizes,
    required this.selectedSize,
    required this.currentPizzaIndex,
  });

  factory PizzaState.initial() {
    return PizzaState(
      pizzas: [],
      pizzaSizes: [],
      selectedSize: 1, // Default to Medium
      currentPizzaIndex: 0,
    );
  }

  PizzaState copyWith({
    List<Pizza>? pizzas,
    List<String>? pizzaSizes,
    int? selectedSize,
    int? currentPizzaIndex,
  }) {
    return PizzaState(
      pizzas: pizzas ?? this.pizzas,
      pizzaSizes: pizzaSizes ?? this.pizzaSizes,
      selectedSize: selectedSize ?? this.selectedSize,
      currentPizzaIndex: currentPizzaIndex ?? this.currentPizzaIndex,
    );
  }
}

final pizzaViewModelProvider =
    StateNotifierProvider<PizzaViewModel, PizzaState>((ref) {
  return PizzaViewModel();
});

