import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/features/home/presentation/home_provider.dart';

final gameDetailProvider = FutureProvider.family<GameModel?, String>((ref, id) async {
  final repository = ref.watch(homeRepositoryProvider);
  return repository.getGameById(id);
});
