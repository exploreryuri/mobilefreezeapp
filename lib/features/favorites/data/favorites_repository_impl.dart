// lib/features/favorites/data/favorites_repository_impl.dart
import '../../recipes/data/models/recipe_model.dart';
import '../../recipes/domain/entities/recipe.dart';
import '../domain/favorites_repository.dart';
import 'datasources/favorites_remote_ds.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDS _ds;
  FavoritesRepositoryImpl(this._ds);

  List<Recipe> _map(List<RecipeModel> m) => m.map((e)=>e.toEntity()).toList();

  @override
  Future<List<Recipe>> myFavorites({int limit = 20, int offset = 0}) async {
    final list = await _ds.myFavorites(limit, offset);
    return _map(list);
  }

  @override
  Future<FavoriteStatus> status(int id) => _ds.status(id);

  @override
  Future<Recipe> add(int id) async => (await _ds.add(id)).toEntity();

  @override
  Future<Recipe> remove(int id) async => (await _ds.remove(id)).toEntity();
}
