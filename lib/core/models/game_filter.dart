class GameFilter {
  final String query;
  final List<String> selectedGenres;
  final List<String> selectedPlatforms;
  final bool? isFree;

  const GameFilter({
    this.query = '',
    this.selectedGenres = const [],
    this.selectedPlatforms = const [],
    this.isFree,
  });

  GameFilter copyWith({
    String? query,
    List<String>? selectedGenres,
    List<String>? selectedPlatforms,
    bool? isFree,
  }) {
    return GameFilter(
      query: query ?? this.query,
      selectedGenres: selectedGenres ?? this.selectedGenres,
      selectedPlatforms: selectedPlatforms ?? this.selectedPlatforms,
      isFree: isFree ?? this.isFree,
    );
  }
}
