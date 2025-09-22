abstract class FavEvent {}

class FavLoadAll extends FavEvent {
  final String? query; // фильтрация «понравилось»
  FavLoadAll({this.query});
}
class FavLoadMoreRecent extends FavEvent {}
class FavLoadMoreLiked extends FavEvent {}
