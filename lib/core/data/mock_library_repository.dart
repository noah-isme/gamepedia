import 'dart:async';
import 'package:gamepedia/core/data/library_game.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:rxdart/rxdart.dart';

class MockLibraryRepository {
  // Simulating database with BehaviorSubject for reactive updates
  final _gamesSubject = BehaviorSubject<List<LibraryGame>>.seeded([]);

  Stream<List<LibraryGame>> watchGames() => _gamesSubject.stream;

  void addGame(GameModel game) {
    final current = _gamesSubject.value;
    if (current.any((g) => g.gameId == game.id)) return; // Already exists

    final newGame = LibraryGame(
      gameId: game.id,
      title: game.title,
      coverUrl: game.coverUrl,
      addedAt: DateTime.now(),
      status: GameStatus.backlog,
    );

    _gamesSubject.add([...current, newGame]);
  }

  void removeGame(String gameId) {
    final current = _gamesSubject.value;
    _gamesSubject.add(current.where((g) => g.gameId != gameId).toList());
  }

  void updateStatus(String gameId, GameStatus status) {
    final current = _gamesSubject.value;
    final index = current.indexWhere((g) => g.gameId == gameId);
    if (index != -1) {
      final updatedGame = current[index].copyWith(status: status);
      final newList = List<LibraryGame>.from(current);
      newList[index] = updatedGame;
      _gamesSubject.add(newList);
    }
  }

  void toggleFavorite(String gameId) {
    final current = _gamesSubject.value;
    final index = current.indexWhere((g) => g.gameId == gameId);
    if (index != -1) {
      final updatedGame = current[index].copyWith(isFavorite: !current[index].isFavorite);
      final newList = List<LibraryGame>.from(current);
      newList[index] = updatedGame;
      _gamesSubject.add(newList);
    }
  }
  
  bool isGameInLibrary(String gameId) {
    return _gamesSubject.value.any((g) => g.gameId == gameId);
  }
}
