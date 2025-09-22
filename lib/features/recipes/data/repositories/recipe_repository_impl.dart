import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_detail.dart';
import '../../domain/repositories/recipe_repository.dart';

import '../datasources/recipe_remote_ds.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeRemoteDS _ds;
  RecipeRepositoryImpl(this._ds);

  @override
  Future<List<Recipe>> list({String? q, int? purposeId, int limit = 50, int offset = 0}) async {
    final models = await _ds.list(q, limit, offset, purposeId); // <— передали purpose
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<RecipeDetail> getDetail(int id) async {
    // 1) основной рецепт
    final rm = await _ds.getOne(id); // RecipeModel

    // 2) ингредиенты
    final ingModels = await _ds.ingredients(id); // List<RecipeIngredientModel>

    // 3) маппинг → доменная сущность
    final steps = (rm.instructions ?? '')
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final ingredients = ingModels.map((m) => RecipeIngredient(
      id: m.id,
      name: m.name,
      amountText: m.amountText,
      amount: m.amount,
      unit: m.unit,
    )).toList();

    return RecipeDetail(
      id: rm.id,
      title: rm.title,
      imageUrl: rm.imageUrl,
      description: rm.description,
      cookTimeMin: rm.cookTimeMin,
      // если бек не шлёт name для категории — оставь null
      categoryName: rm.categoryName,
      steps: steps,
      ingredients: ingredients,
    );
  }
  @override
  Future<List<Recipe>> findByIngredients(
    List<String> names, {
    int limit = 50,
    int offset = 0,
    double threshold = 0.35,
  }) async {
    final models = await _ds.byAll(
      {"ingredients": names},
      limit: limit,
      offset: offset,
      threshold: threshold,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<bool> isFavorited(int id) async {
    final m = await _ds.favoriteStatus(id);
    return (m.favorited as bool?) ?? false;
  }

  @override
  Future<void> addFavorite(int id) async {
    await _ds.addFavorite(id);
  }

  @override
  Future<void> removeFavorite(int id) async {
    await _ds.removeFavorite(id);
  }

  @override
  Future<List<Recipe>> myFavorites({int limit = 50, int offset = 0}) async {
    final res = await _ds.myFavorites(limit, offset);
    return res.map((m) => m.toEntity()).toList();
  }

  @override
  Future<({bool favorited, int count})> favoriteStatus(int id) async {
    final dto = await _ds.favoriteStatus(id);
    return (favorited: dto.favorited, count: dto.favoritesCount);
  }
}
