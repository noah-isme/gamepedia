class GameModel {
  final String id;
  final String title;
  final String coverUrl;
  final double rating;
  final List<String> genres;
  final String platform;
  final bool isFree;
  final String? releaseDate;
  final String? developer;
  final String? description;

  const GameModel({
    required this.id,
    required this.title,
    required this.coverUrl,
    required this.rating,
    this.genres = const [],
    required this.platform,
    this.isFree = false,
    this.releaseDate,
    this.developer,
    this.description,
  });

  // Basic mock JSON serialization if needed later
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'coverUrl': coverUrl,
      'rating': rating,
      'genres': genres,
      'platform': platform,
      'isFree': isFree,
      'releaseDate': releaseDate,
      'developer': developer,
      'description': description,
    };
  }
}
