// lib/features/recipes/presentation/bloc/recipe_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/recipe_repository.dart';
import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final RecipeRepository repo;
  RecipeBloc(this.repo) : super(const RecipeState()) {
    on<LoadRecipes>((e, emit) async {
      emit(state.copyWith(loading: true, error: null, query: e.query, purposeId: e.purpose, offset: 0));
      try {
        final list = await repo.list(q: e.query, purposeId: e.purpose, limit: 50, offset: 0);
        emit(state.copyWith(loading: false, items: list, hasMore: list.length == 50));
      } catch (err) {
        emit(state.copyWith(loading: false, error: err.toString()));
      }
    });

    on<SearchByIngredients>((e, emit) async {
      emit(state.copyWith(loading: true, error: null));
      try {
        final list = await repo.findByIngredients(e.names);
        emit(state.copyWith(loading: false, items: list));
      } catch (err) {
        emit(state.copyWith(loading: false, error: err.toString()));
      }
    });

    on<LoadMoreRecipes>((e, emit) async {
      if (state.loadingMore || !state.hasMore) return;
      emit(state.copyWith(loadingMore: true));
      try {
        final next = await repo.list(q: state.query, purposeId: state.purposeId, limit: 50, offset: state.offset + 50);
        emit(state.copyWith(
          loadingMore: false,
          items: [...state.items, ...next],
          offset: state.offset + 50,
          hasMore: next.length == 50,
        ));
      } catch (err) {
        emit(state.copyWith(loadingMore: false, error: err.toString()));
      }
    });
  }
}

class RecipeDetailBloc extends Bloc<RecipeDetailEvent, RecipeDetailState> {
  final RecipeRepository repo;
  RecipeDetailBloc(this.repo): super(const RecipeDetailState()) {
    on<LoadRecipeDetail>((e, emit) async {
      emit(state.copyWith(loading: true, error: null));
      try {
        final d = await repo.getDetail(e.id);
        emit(RecipeDetailState(loading: false, data: d));
      } catch (err) {
        emit(RecipeDetailState(loading: false, error: err.toString()));
      }
    });
  }
}
