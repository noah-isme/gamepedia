enum GameStatus { playing, completed, backlog, dropped }

class LibraryGame {
  final String gameId;
  final String title;
  final String coverUrl;
  final GameStatus status;
  final bool isFavorite;
  final double progress;
  final DateTime addedAt;

  const LibraryGame({
    required this.gameId,
    required this.title,
    required this.coverUrl,
    this.status = GameStatus.backlog,
    this.isFavorite = false,
    this.progress = 0.0,
    required this.addedAt,
  });

  LibraryGame copyWith({
    GameStatus? status,
    bool? isFavorite,
    double? progress,
  }) {
    return LibraryGame(
      gameId: gameId,
      title: title,
      coverUrl: coverUrl,
      status: status ?? this.status,
      isFavorite: isFavorite ?? this.isFavorite,
      progress: progress ?? this.progress,
      addedAt: addedAt,
    );
  }
}
