import '../entities/recipe.dart';
import '../entities/recipe_detail.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> list({String? q, int? purposeId, int limit, int offset});
  Future<RecipeDetail> getDetail(int id);
  Future<List<Recipe>> findByIngredients(
    List<String> names, {
    int limit = 50,
    int offset = 0,
    double threshold = 0.35,
  });
  Future<bool> isFavorited(int id);
  Future<void> addFavorite(int id);
  Future<void> removeFavorite(int id);
  Future<List<Recipe>> myFavorites({int limit, int offset});
  Future<({bool favorited, int count})> favoriteStatus(int id);
  
}