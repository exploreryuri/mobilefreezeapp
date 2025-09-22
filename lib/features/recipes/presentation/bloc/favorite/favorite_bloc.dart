import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/recipe_repository.dart';
import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final RecipeRepository repo;

  FavoriteBloc(this.repo) : super(const FavoriteState()) {
    on<FavoriteLoad>(_onLoad);
    on<FavoriteToggle>(_onToggle);
  }

  Future<void> _onLoad(FavoriteLoad e, Emitter<FavoriteState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      final s = await repo.favoriteStatus(e.recipeId);
      emit(FavoriteState(loading: false, favorited: s.favorited, count: s.count));
    } catch (err) {
      emit(state.copyWith(loading: false, error: err.toString()));
    }
  }

  Future<void> _onToggle(FavoriteToggle e, Emitter<FavoriteState> emit) async {
    // оптимистичное обновление
    final wasFav = state.favorited;
    final wasCnt = state.count;
    final nowFav = !wasFav;
    final nowCnt = wasCnt + (nowFav ? 1 : -1).clamp(-wasCnt, 1);

    emit(state.copyWith(favorited: nowFav, count: nowCnt));

    try {
      if (nowFav) {
        await repo.addFavorite(e.recipeId);
      } else {
        await repo.removeFavorite(e.recipeId);
      }
      // опционально: сверим состояние с сервером
      final s = await repo.favoriteStatus(e.recipeId);
      emit(state.copyWith(favorited: s.favorited, count: s.count));
    } catch (err) {
      // откат при неудаче
      emit(state.copyWith(favorited: wasFav, count: wasCnt, error: err.toString()));
    }
  }
}
