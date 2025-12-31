import 'package:flutter_test/flutter_test.dart';
import 'package:gamepedia/core/data/library_game.dart';
import 'package:gamepedia/core/data/mock_game_repository.dart';
import 'package:gamepedia/core/data/mock_library_repository.dart';
import 'package:gamepedia/core/models/game_filter.dart';
import 'package:gamepedia/core/models/game_model.dart';

void main() {
  group('MockGameRepository Tests', () {
    late MockGameRepository gameRepo;

    setUp(() {
      gameRepo = MockGameRepository();
    });

    test('getAllGames returns list of games', () async {
      final games = await gameRepo.getAllGames();
      expect(games, isNotEmpty);
      expect(games.length, greaterThan(0));
    });

    test('getGameById returns correct game', () async {
      final game = await gameRepo.getGameById('1');
      expect(game, isNotNull);
      expect(game?.title, 'Cyberpunk 2077: Phantom Liberty');
    });

    test('searchGames filters by title', () async {
      final filter = GameFilter(query: 'Mario');
      final results = await gameRepo.searchGames(filter);
      expect(results, isNotEmpty);
      expect(results.first.title, contains('Mario'));
    });

    test('searchGames filters by genre', () async {
      final filter = GameFilter(selectedGenres: ['RPG']);
      final results = await gameRepo.searchGames(filter);
      expect(results.any((g) => g.genres.contains('RPG')), isTrue);
    });
  });

  group('MockLibraryRepository Tests', () {
    late MockLibraryRepository libraryRepo;
    final testGame = const GameModel(
      id: '99',
      title: 'Test Game',
      coverUrl: 'http://test.com/img.jpg',
      rating: 5.0,
      genres: ['Test'],
      platform: 'PC',
    );

    setUp(() {
      libraryRepo = MockLibraryRepository();
    });

    test('addGame adds game to stream', () async {
      libraryRepo.addGame(testGame);
      
      expect(libraryRepo.isGameInLibrary(testGame.id), isTrue);
      
      final games = await libraryRepo.watchGames().first;
      expect(games.length, 1);
      expect(games.first.title, testGame.title);
    });

    test('removeGame removes game from stream', () async {
      libraryRepo.addGame(testGame);
      expect(libraryRepo.isGameInLibrary(testGame.id), isTrue);

      libraryRepo.removeGame(testGame.id);
      expect(libraryRepo.isGameInLibrary(testGame.id), isFalse);
      
      final games = await libraryRepo.watchGames().first;
      expect(games, isEmpty);
    });

    test('updateStatus updates game status', () async {
      libraryRepo.addGame(testGame);
      libraryRepo.updateStatus(testGame.id, GameStatus.playing);

      final games = await libraryRepo.watchGames().first;
      expect(games.first.status, GameStatus.playing);
    });

    test('toggleFavorite toggles isFavorite', () async {
      libraryRepo.addGame(testGame);
      expect(libraryRepo.watchGames().map((list) => list.first.isFavorite), emits(false));

      libraryRepo.toggleFavorite(testGame.id);
      
      final games = await libraryRepo.watchGames().first;
      expect(games.first.isFavorite, isTrue);
    });
  });
}
