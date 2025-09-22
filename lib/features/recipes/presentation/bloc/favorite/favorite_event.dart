abstract class FavoriteEvent {
  const FavoriteEvent();
}

class FavoriteLoad extends FavoriteEvent {
  final int recipeId;
  const FavoriteLoad(this.recipeId);
}

class FavoriteToggle extends FavoriteEvent {
  final int recipeId;
  const FavoriteToggle(this.recipeId);
}