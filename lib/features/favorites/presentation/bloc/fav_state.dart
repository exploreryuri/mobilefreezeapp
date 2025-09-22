import '../../../recipes/domain/entities/recipe.dart';

class FavState {
  final bool loadingRecent;
  final bool loadingLiked;
  final List<Recipe> recent;
  final List<Recipe> liked;
  final bool hasMoreRecent;
  final bool hasMoreLiked;
  final int recentOffset;
  final int likedOffset;
  final String? query; // пока не фильтруем на сервере

  const FavState({
    this.loadingRecent = false,
    this.loadingLiked = false,
    this.recent = const [],
    this.liked = const [],
    this.hasMoreRecent = false,
    this.hasMoreLiked = false,
    this.recentOffset = 0,
    this.likedOffset = 0,
    this.query,
  });

  FavState copyWith({
    bool? loadingRecent,
    bool? loadingLiked,
    List<Recipe>? recent,
    List<Recipe>? liked,
    bool? hasMoreRecent,
    bool? hasMoreLiked,
    int? recentOffset,
    int? likedOffset,
    String? query,
  }) {
    return FavState(
      loadingRecent: loadingRecent ?? this.loadingRecent,
      loadingLiked:  loadingLiked  ?? this.loadingLiked,
      recent:        recent        ?? this.recent,
      liked:         liked         ?? this.liked,
      hasMoreRecent: hasMoreRecent ?? this.hasMoreRecent,
      hasMoreLiked:  hasMoreLiked  ?? this.hasMoreLiked,
      recentOffset:  recentOffset  ?? this.recentOffset,
      likedOffset:   likedOffset   ?? this.likedOffset,
      query:         query         ?? this.query,
    );
  }
}
