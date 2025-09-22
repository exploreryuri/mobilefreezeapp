// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_ingredient_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipeIngredientModel _$RecipeIngredientModelFromJson(
  Map<String, dynamic> json,
) => RecipeIngredientModel(
  id: (json['id'] as num).toInt(),
  recipeId: (json['recipe_id'] as num).toInt(),
  name: json['name'] as String,
  amount: (json['amount'] as num?)?.toDouble(),
  unit: json['unit'] as String?,
  amountText: json['amount_text'] as String?,
);

Map<String, dynamic> _$RecipeIngredientModelToJson(
  RecipeIngredientModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'recipe_id': instance.recipeId,
  'name': instance.name,
  'amount': instance.amount,
  'unit': instance.unit,
  'amount_text': instance.amountText,
};
