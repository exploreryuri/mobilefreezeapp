// lib/features/recipes/data/models/recipe_model.dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/recipe.dart';

part 'recipe_model.g.dart';

@JsonSerializable()
class RecipeModel {
  final int id;
  final String title;

  @JsonKey(name: 'image_url')
  final String? imageUrl;

  final String? description;

  @JsonKey(name: 'cook_time_min')
  final int? cookTimeMin;

  @JsonKey(name: 'views_count')
  final int? viewsCount;

  @JsonKey(name: 'favorites_count')
  final int? favoritesCount;

  /// если на бэке ты отдаёшь имя категории
  @JsonKey(name: 'category_name')
  final String? categoryName;

  @JsonKey(name: 'instructions')
  final String? instructions;

  RecipeModel({
    required this.id,
    required this.title,
    this.imageUrl,
    this.description,
    this.cookTimeMin,
    this.viewsCount,
    this.favoritesCount,
    this.categoryName,
    this.instructions
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json)
    => _$RecipeModelFromJson(json);
  Map<String, dynamic> toJson() => _$RecipeModelToJson(this);

  Recipe toEntity() => Recipe(
    id: id,
    title: title,
    imageUrl: imageUrl,
    description: description,
    cookTimeMin: cookTimeMin,
    // важное место — дефолты вместо null:
    viewsCount: viewsCount ?? 0,
    favoritesCount: favoritesCount ?? 0,
    categoryName: categoryName,
  );
}
