import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../../../recipes/data/models/recipe_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'favorites_remote_ds.g.dart';

@RestApi()
abstract class FavoritesRemoteDS {
  factory FavoritesRemoteDS(Dio dio, {String baseUrl}) = _FavoritesRemoteDS;

  /// Мои избранные (по текущему пользователю, JWT обязателен)
  @GET('/api/me/favorites')
  Future<List<RecipeModel>> myFavorites(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );

  /// Статус избранного для рецепта
  @GET('/api/recipes/{id}/favorite')
  Future<FavoriteStatus> status(@Path('id') int id);

  /// Добавить в избранное (идемпотентно)
  @POST('/api/recipes/{id}/favorite')
  Future<RecipeModel> add(@Path('id') int id);

  /// Удалить из избранного (идемпотентно)
  @DELETE('/api/recipes/{id}/favorite')
  Future<RecipeModel> remove(@Path('id') int id);
}

@JsonSerializable()
class FavoriteStatus {
  final bool favorited;
  final int favorites_count;
  FavoriteStatus({required this.favorited, required this.favorites_count});
  factory FavoriteStatus.fromJson(Map<String, dynamic> json) => _$FavoriteStatusFromJson(json);
  Map<String, dynamic> toJson() => _$FavoriteStatusToJson(this);
}
