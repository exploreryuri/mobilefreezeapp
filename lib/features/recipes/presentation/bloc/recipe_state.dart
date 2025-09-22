import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_detail.dart';

class RecipeState {
  final bool loading;        // первичная загрузка
  final bool loadingMore;    // догрузка
  final String? error;
  final List<Recipe> items;
  final bool hasMore;        // есть ли ещё страница
  final String? query;       // текущий поисковый запрос
  final int? purposeId;
  final int offset;          // текущий оффсет

  const RecipeState({
    this.loading = false,
    this.loadingMore = false,
    this.error,
    this.items = const [],
    this.hasMore = true,
    this.query,
    this.purposeId,
    this.offset = 0,
  });

  RecipeState copyWith({
    bool? loading,
    bool? loadingMore,
    String? error,
    List<Recipe>? items,
    bool? hasMore,
    String? query,
    int? purposeId,
    int? offset,
  }) {
    return RecipeState(
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      error: error,
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      query: query ?? this.query,
      purposeId: purposeId ?? this.purposeId,
      offset: offset ?? this.offset,
    );
  }
}
class RecipeDetailState {
  final bool loading;
  final String? error;
  final RecipeDetail? data;

  const RecipeDetailState({this.loading=true, this.error, this.data});

  RecipeDetailState copyWith({bool? loading, String? error, RecipeDetail? data}) =>
      RecipeDetailState(
        loading: loading ?? this.loading,
        error: error,
        data: data ?? this.data,
      );
}