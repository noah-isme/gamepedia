import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamepedia/core/models/game_filter.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/features/home/presentation/home_provider.dart';

// State provider for the current filter configuration
final explorerFilterProvider = StateProvider<GameFilter>((ref) {
  return const GameFilter();
});

// Future provider that fetches games based on the filter
final explorerResultsProvider = FutureProvider<List<GameModel>>((ref) async {
  final filter = ref.watch(explorerFilterProvider);
  final repository = ref.watch(homeRepositoryProvider); // Shared repo
  
  // Debounce logic for text search
  if (filter.query.isNotEmpty) {
     // Simple debounce simulation: wait a bit if we wanted, 
     // but Riverpod's standard debounce is usually done in the notifier or UI.
     // For now, we rely on the repository delay.
  }

  return repository.searchGames(filter);
});

// Derived state to check if any filter is active
final isFilterActiveProvider = Provider<bool>((ref) {
  final filter = ref.watch(explorerFilterProvider);
  return filter.query.isNotEmpty || 
         filter.selectedGenres.isNotEmpty || 
         filter.selectedPlatforms.isNotEmpty || 
         filter.isFree == true;
});
