import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../models/favorite_status_dto.dart';
import '../models/recipe_ingredient_model.dart';
import '../models/recipe_model.dart';

part 'recipe_remote_ds.g.dart';

@RestApi()
abstract class RecipeRemoteDS {
  factory RecipeRemoteDS(Dio dio, {String baseUrl}) = _RecipeRemoteDS;

  @GET('/api/recipes/')
  Future<List<RecipeModel>> list(
    @Query('q') String? q,
    @Query('limit') int limit,
    @Query('offset') int offset,
    @Query('purpose_id') int? purposeId,
  );

  @GET('/api/recipes/{recipe_id}')
  Future<RecipeModel> getOne (
    @Path('recipe_id') int recipeId
  );

  @GET('/api/recipes/{recipe_id}/ingredients/')
  Future<List<RecipeIngredientModel>> ingredients(
    @Path('recipe_id') int recipeId,
  );

  @POST('/api/recipes/recommendations/by-all-ingredients')
  Future<List<RecipeModel>> byAll(
    @Body() Map<String, dynamic> body,{
    @Query('limit') int limit = 50,
    @Query('offset') int offset = 0,
    @Query('threshold') double threshold = 0.35
  });

  @GET('/api/recipes/{id}/favorite')
Future<FavoriteStatusDto> favoriteStatus(@Path('id') int id);

  @POST('/api/recipes/{id}/favorite')
  Future<RecipeModel> addFavorite(@Path('id') int id);

  @DELETE('/api/recipes/{id}/favorite')
  Future<RecipeModel> removeFavorite(@Path('id') int id);

  @GET('/api/me/favorites')
  Future<List<RecipeModel>> myFavorites(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );
}