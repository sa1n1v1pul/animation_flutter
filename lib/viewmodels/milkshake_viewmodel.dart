import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animation_flutter/models/milkshake_model.dart';
import 'package:animation_flutter/services/milkshake_service.dart';

class MilkshakeViewModel extends StateNotifier<MilkshakeState> {
  MilkshakeViewModel() : super(MilkshakeState.initial()) {
    _loadMilkshakes();
  }

  void _loadMilkshakes() {
    state = state.copyWith(
      milkshakes: MilkshakeService.getMilkshakes(),
    );
  }

  void setCurrentPage(int page) {
    final actualPage = page % state.milkshakes.length;
    state = state.copyWith(currentPage: actualPage);
  }

  MilkshakeModel get currentMilkshake => state.milkshakes[state.currentPage];
}

class MilkshakeState {
  final List<MilkshakeModel> milkshakes;
  final int currentPage;

  MilkshakeState({
    required this.milkshakes,
    required this.currentPage,
  });

  factory MilkshakeState.initial() {
    return MilkshakeState(
      milkshakes: [],
      currentPage: 0,
    );
  }

  MilkshakeState copyWith({
    List<MilkshakeModel>? milkshakes,
    int? currentPage,
  }) {
    return MilkshakeState(
      milkshakes: milkshakes ?? this.milkshakes,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

final milkshakeViewModelProvider =
    StateNotifierProvider<MilkshakeViewModel, MilkshakeState>((ref) {
  return MilkshakeViewModel();
});

