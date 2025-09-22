class FavoriteState {
  final bool loading;
  final bool favorited;
  final int count;
  final String? error;

  const FavoriteState({
    this.loading = false,
    this.favorited = false,
    this.count = 0,
    this.error,
  });

  FavoriteState copyWith({
    bool? loading,
    bool? favorited,
    int? count,
    String? error,
  }) {
    return FavoriteState(
      loading: loading ?? this.loading,
      favorited: favorited ?? this.favorited,
      count: count ?? this.count,
      error: error,
    );
  }
}
