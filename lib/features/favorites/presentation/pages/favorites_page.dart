import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../recipes/presentation/pages/recipe_detail_page.dart';
import '../../../recipes/presentation/widgets/search_with_filter.dart';
import '../../../recipes/domain/repositories/recipe_repository.dart';

import '../../domain/favorites_repository.dart';
import '../bloc/fav_bloc.dart';
import '../bloc/fav_event.dart';
import '../bloc/fav_state.dart';
import '../widgets/recent_thumb_card.dart';
import '../widgets/liked_row_tile.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavBloc(
        GetIt.I<FavoritesRepository>(),
        GetIt.I<RecipeRepository>(),
      )..add(FavLoadAll()),
      child: const _FavoritesView(),
    );
  }
}

class _FavoritesView extends StatefulWidget {
  const _FavoritesView();

  @override
  State<_FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<_FavoritesView> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        centerTitle: false,
        title: Text('Избранное', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
      ),
      body: BlocBuilder<FavBloc, FavState>(
        builder: (context, s) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: [
              SearchWithFilter(
                controller: _ctrl,
                hint: 'Поиск сохранённых рецептов...',
                onChanged: (q) => context.read<FavBloc>().add(FavLoadAll(query: q.isEmpty ? null : q)),
              ),
              const SizedBox(height: 16),

              // Недавно просмотрено
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Недавно просмотрено', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  if (s.hasMoreRecent)
                    TextButton(
                      onPressed: () => context.read<FavBloc>().add(FavLoadMoreRecent()),
                      child: const Text('Ещё'),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 110,
                child: s.recent.isEmpty && s.loadingRecent
                    ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: s.recent.length + (s.hasMoreRecent ? 1 : 0),
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (ctx, i) {
                          final isMoreCard = s.hasMoreRecent && i == s.recent.length;
                          if (isMoreCard) {
                            return _MoreCard(
                              onTap: () => context.read<FavBloc>().add(FavLoadMoreRecent()),
                              text: 'Ещё',
                            );
                          }
                          final r = s.recent[i];
                          return RecentThumbCard(
                            recipe: r,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => RecipeDetailPage(recipeId: r.id)),
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 20),
              Text('Понравилось', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),

              if (s.liked.isEmpty && s.loadingLiked)
                const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator(strokeWidth: 2)))
              else
                ...s.liked.map((r) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: LikedRowTile(
                        recipe: r,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => RecipeDetailPage(recipeId: r.id)),
                        ),
                      ),
                    )),

              if (s.hasMoreLiked)
                Center(
                  child: TextButton(
                    onPressed: () => context.read<FavBloc>().add(FavLoadMoreLiked()),
                    child: const Text('Ещё'),
                  ),
                ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _MoreCard extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  const _MoreCard({required this.onTap, required this.text});

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 116,
        decoration: BoxDecoration(
          color: c.primaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
