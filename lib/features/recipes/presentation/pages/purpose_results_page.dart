import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_state.dart';
import '../bloc/recipe_event.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_page.dart';

class PurposeResultsPage extends StatelessWidget {
  final String? title;
  const PurposeResultsPage({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: BlocBuilder<RecipeBloc, RecipeState>(
        builder: (context, state) {
          if (state.loading && state.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null) {
            return Center(child: Text(state.error!));
          }
          if (state.items.isEmpty) {
            return const Center(child: Text('Нет рецептов'));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.pixels + 200 >= n.metrics.maxScrollExtent && !state.loadingMore && state.hasMore) {
                context.read<RecipeBloc>().add(LoadMoreRecipes());
              }
              return false;
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: state.items.length + (state.loadingMore ? 1 : 0),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (ctx, i) {
                if (i >= state.items.length) {
                  return const Center(child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ));
                }
                final r = state.items[i];
                return RecipeCard(
                  recipe: r,
                  onTap: () => Navigator.push(ctx, MaterialPageRoute(
                    builder: (_) => RecipeDetailPage(recipeId: r.id),
                  )),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
