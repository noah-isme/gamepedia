import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/core/models/game_filter.dart';

class MockGameRepository {
  final List<GameModel> _allGames = [
    const GameModel(
      id: '1',
      title: 'Cyberpunk 2077: Phantom Liberty',
      coverUrl: 'https://images.unsplash.com/photo-1605901309584-818e25960b8f?q=80&w=1000&auto=format&fit=crop',
      rating: 4.8,
      genres: ['RPG', 'FPS', 'Open World'],
      platform: 'PC, PS5, Xbox',
      description: 'Return to Night City in this spy-thriller expansion...',
    ),
    const GameModel(
      id: '2',
      title: 'Baldur\'s Gate 3',
      coverUrl: 'https://images.unsplash.com/photo-1628151015968-3a4429e9ef04?q=80&w=400&auto=format&fit=crop',
      rating: 4.9,
      genres: ['RPG', 'Strategy'],
      platform: 'PC, PS5',
    ),
    const GameModel(
      id: '3',
      title: 'Starfield',
      coverUrl: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?q=80&w=400&auto=format&fit=crop',
      rating: 4.2,
      genres: ['RPG', 'Space'],
      platform: 'Xbox, PC',
    ),
    const GameModel(
      id: '4',
      title: 'The Finals',
      coverUrl: 'https://images.unsplash.com/photo-1552820728-8b83bb6b773f?q=80&w=400&auto=format&fit=crop',
      rating: 4.5,
      genres: ['FPS', 'Multiplayer'],
      platform: 'PC, PS5, Xbox',
      isFree: true,
    ),
    const GameModel(
      id: '5',
      title: 'Hollow Knight',
      coverUrl: 'https://images.unsplash.com/photo-1500964757637-c85e8a162699?q=80&w=400&auto=format&fit=crop',
      rating: 4.9,
      genres: ['Metroidvania', 'Indie'],
      platform: 'All Platforms',
    ),
    const GameModel(
      id: '6',
      title: 'Sea of Stars',
      coverUrl: 'https://images.unsplash.com/photo-1496345962527-2949031d9d16?q=80&w=400&auto=format&fit=crop',
      rating: 4.7,
      genres: ['RPG', 'Retro'],
      platform: 'PC, Switch',
    ),
    const GameModel(
      id: '7',
      title: 'Super Mario Wonder',
      coverUrl: 'https://images.unsplash.com/photo-1620553755288-51855a9b8849?q=80&w=400&auto=format&fit=crop',
      rating: 4.8,
      genres: ['Platformer', 'Family'],
      platform: 'Switch',
    ),
    const GameModel(
      id: '8',
      title: 'Apex Legends',
      coverUrl: 'https://images.unsplash.com/photo-1596395811776-8805cb799bc1?q=80&w=400&auto=format&fit=crop',
      rating: 4.4,
      genres: ['FPS', 'Battle Royale'],
      platform: 'All Platforms',
      isFree: true,
    ),
  ];

  Future<List<GameModel>> getFeaturedGames() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _allGames.where((g) => g.id == '1' || g.id == '10').toList();
  }

  Future<List<GameModel>> getTrendingGames() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return _allGames.where((g) => ['2', '3', '4'].contains(g.id)).toList();
  }

  Future<List<GameModel>> getRecommendedGames() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    return _allGames.where((g) => ['5', '6'].contains(g.id)).toList();
  }

  // New Search Method
  Future<List<GameModel>> searchGames(GameFilter filter) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return _allGames.where((game) {
      // Text Search
      if (filter.query.isNotEmpty) {
        final query = filter.query.toLowerCase();
        final matchesTitle = game.title.toLowerCase().contains(query);
        final matchesGenre = game.genres.any((g) => g.toLowerCase().contains(query));
        if (!matchesTitle && !matchesGenre) return false;
      }

      // Genre Filter
      if (filter.selectedGenres.isNotEmpty) {
        final hasGenre = filter.selectedGenres.any((g) => game.genres.contains(g));
        if (!hasGenre) return false;
      }

      // Platform Filter
      if (filter.selectedPlatforms.isNotEmpty) {
        // Platform string in model is comma separated "PC, PS5", filter has "PC"
        // Check if any selected platform exists in the game string
        final hasPlatform = filter.selectedPlatforms.any((p) => game.platform.contains(p) || game.platform == 'All Platforms');
        if (!hasPlatform) return false;
      }

      // Free Filter
      if (filter.isFree != null && filter.isFree == true) {
        if (!game.isFree) return false;
      }

      return true;
    }).toList();
  }

  Future<GameModel?> getGameById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return _allGames.firstWhere((g) => g.id == id);
    } catch (_) {
      return null;
    }
  }
  Future<List<GameModel>> getAllGames() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _allGames;
  }
}
