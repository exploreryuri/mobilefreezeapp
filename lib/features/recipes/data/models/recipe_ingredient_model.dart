import 'package:json_annotation/json_annotation.dart';

part 'recipe_ingredient_model.g.dart';

@JsonSerializable()
class RecipeIngredientModel {
  final int id;
  @JsonKey(name: 'recipe_id')
  final int recipeId;
  final String name;
  final double? amount;
  final String? unit;
  @JsonKey(name: 'amount_text')
  final String? amountText;

  RecipeIngredientModel({
    required this.id,
    required this.recipeId,
    required this.name,
    this.amount,
    this.unit,
    this.amountText,
  });

  factory RecipeIngredientModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeIngredientModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeIngredientModelToJson(this);
}