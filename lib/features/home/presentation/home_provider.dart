import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/core/data/mock_game_repository.dart';

final homeRepositoryProvider = Provider<MockGameRepository>((ref) {
  return MockGameRepository();
});

final featuredGamesProvider = FutureProvider<List<GameModel>>((ref) async {
  final repository = ref.watch(homeRepositoryProvider);
  return repository.getFeaturedGames();
});

final trendingGamesProvider = FutureProvider<List<GameModel>>((ref) async {
  final repository = ref.watch(homeRepositoryProvider);
  return repository.getTrendingGames();
});

final recommendedGamesProvider = FutureProvider<List<GameModel>>((ref) async {
  final repository = ref.watch(homeRepositoryProvider);
  return repository.getRecommendedGames();
});
