abstract class RecipeEvent {}

class LoadRecipes extends RecipeEvent {
  final String? query;
  final int? purpose;
  LoadRecipes({this.query, this.purpose});
}

abstract class RecipeDetailEvent {}

class LoadRecipeDetail extends RecipeDetailEvent {
  final int id;
  LoadRecipeDetail(this.id);
}

class SearchByIngredients extends RecipeEvent {
  final List<String> names;
  SearchByIngredients(this.names);
}

class LoadMoreRecipes extends RecipeEvent {}