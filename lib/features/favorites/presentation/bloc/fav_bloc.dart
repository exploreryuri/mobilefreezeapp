import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/favorites_repository.dart';
import '../../../recipes/domain/repositories/recipe_repository.dart';
import '../../../recipes/domain/entities/recipe.dart';
import 'fav_event.dart';
import 'fav_state.dart';

class FavBloc extends Bloc<FavEvent, FavState> {
  final FavoritesRepository favRepo;
  final RecipeRepository recipeRepo;

  FavBloc(this.favRepo, this.recipeRepo) : super(const FavState()) {
    on<FavLoadAll>(_onLoad);
    on<FavLoadMoreRecent>(_onMoreRecent);
    on<FavLoadMoreLiked>(_onMoreLiked);
  }

  static const _recentPage = 12;
  static const _likedPage  = 20;

  Future<void> _onLoad(FavLoadAll e, Emitter<FavState> emit) async {
    emit(state.copyWith(
      loadingRecent: true,
      loadingLiked:  true,
      query: e.query,
      recentOffset: 0,
      likedOffset:  0,
    ));

    try {
      // Параллельно грузим подборку и избранное
      final results = await Future.wait<List<Recipe>>([
        recipeRepo.list(q: null, limit: _recentPage, offset: 0),  // «Недавно» как подборка
        favRepo.myFavorites(limit: _likedPage, offset: 0),        // «Понравилось»
      ]);

      final recent = results[0];
      final liked  = results[1];

      emit(state.copyWith(
        loadingRecent: false,
        loadingLiked:  false,
        recent: recent,
        liked:  liked,
        hasMoreRecent: recent.length == _recentPage,
        hasMoreLiked:  liked.length  == _likedPage,
      ));
    } catch (err) {
      emit(state.copyWith(loadingRecent: false, loadingLiked: false));
    }
  }

  Future<void> _onMoreRecent(FavLoadMoreRecent e, Emitter<FavState> emit) async {
    if (!state.hasMoreRecent || state.loadingRecent) return;
    emit(state.copyWith(loadingRecent: true));
    try {
      final next = await recipeRepo.list(
        q: null, limit: _recentPage, offset: state.recentOffset + _recentPage,
      );
      emit(state.copyWith(
        loadingRecent: false,
        recent: [...state.recent, ...next],
        recentOffset: state.recentOffset + _recentPage,
        hasMoreRecent: next.length == _recentPage,
      ));
    } catch (_) {
      emit(state.copyWith(loadingRecent: false));
    }
  }

  Future<void> _onMoreLiked(FavLoadMoreLiked e, Emitter<FavState> emit) async {
    if (!state.hasMoreLiked || state.loadingLiked) return;
    emit(state.copyWith(loadingLiked: true));
    try {
      final next = await favRepo.myFavorites(
        limit: _likedPage, offset: state.likedOffset + _likedPage,
      );
      emit(state.copyWith(
        loadingLiked: false,
        liked: [...state.liked, ...next],
        likedOffset: state.likedOffset + _likedPage,
        hasMoreLiked: next.length == _likedPage,
      ));
    } catch (_) {
      emit(state.copyWith(loadingLiked: false));
    }
  }
}
