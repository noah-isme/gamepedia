import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamepedia/core/data/library_game.dart';
import 'package:gamepedia/core/data/mock_library_repository.dart';

final libraryRepositoryProvider = Provider<MockLibraryRepository>((ref) {
  return MockLibraryRepository();
});

final libraryGamesProvider = StreamProvider<List<LibraryGame>>((ref) {
  final repository = ref.watch(libraryRepositoryProvider);
  return repository.watchGames();
});
