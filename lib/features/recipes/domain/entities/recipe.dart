class Recipe {
  final int id;
  final String title;
  final String? imageUrl;
  final int? cookTimeMin;
  final String? categoryName;
  final int? viewsCount;
  final int? favoritesCount;
  final String? description;
  final String? instructions;
  Recipe({required this.id, required this.title, this.imageUrl, this.categoryName, this.cookTimeMin, this.viewsCount, this.favoritesCount, this.description, this.instructions});
}