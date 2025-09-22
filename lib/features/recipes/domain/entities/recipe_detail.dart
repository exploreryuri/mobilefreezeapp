class RecipeDetail {
  final int id;
  final String title;
  final String? imageUrl;
  final String? description;
  final int? cookTimeMin;
  final String? categoryName; // можно заполнить на бэке, либо позже
  final List<RecipeIngredient> ingredients;
  final List<String> steps; // из instructions, split по \n

  RecipeDetail({
    required this.id,
    required this.title,
    this.imageUrl,
    this.description,
    this.cookTimeMin,
    this.categoryName,
    this.ingredients = const [],
    this.steps = const [],
  });
}

class RecipeIngredient {
  final int id;
  final String name;
  final String? amountText;
  final double? amount;
  final String? unit;

  RecipeIngredient({
    required this.id,
    required this.name,
    this.amountText,
    this.amount,
    this.unit,
  });
}
