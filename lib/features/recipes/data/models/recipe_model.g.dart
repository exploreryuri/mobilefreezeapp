// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipeModel _$RecipeModelFromJson(Map<String, dynamic> json) => RecipeModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  imageUrl: json['image_url'] as String?,
  description: json['description'] as String?,
  cookTimeMin: (json['cook_time_min'] as num?)?.toInt(),
  viewsCount: (json['views_count'] as num?)?.toInt(),
  favoritesCount: (json['favorites_count'] as num?)?.toInt(),
  categoryName: json['category_name'] as String?,
  instructions: json['instructions'] as String?,
);

Map<String, dynamic> _$RecipeModelToJson(RecipeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image_url': instance.imageUrl,
      'description': instance.description,
      'cook_time_min': instance.cookTimeMin,
      'views_count': instance.viewsCount,
      'favorites_count': instance.favoritesCount,
      'category_name': instance.categoryName,
      'instructions': instance.instructions,
    };
