// lib/features/favorites/domain/favorites_repository.dart
import '../../recipes/domain/entities/recipe.dart';
import '../../favorites/data/datasources/favorites_remote_ds.dart';

abstract class FavoritesRepository {
  Future<List<Recipe>> myFavorites({int limit, int offset});
  Future<FavoriteStatus> status(int id);
  Future<Recipe> add(int id);
  Future<Recipe> remove(int id);
}
