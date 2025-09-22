import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/di.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../bloc/favorite/favorite_bloc.dart';
import '../bloc/favorite/favorite_event.dart';
import '../bloc/favorite/favorite_state.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';

// <-- добавь импорты для избранного

class RecipeDetailPage extends StatelessWidget {
  final int recipeId;
  const RecipeDetailPage({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Детали рецепта
        BlocProvider(
          create: (_) => RecipeDetailBloc(sl<RecipeRepository>())
            ..add(LoadRecipeDetail(recipeId)),
        ),
        // Избранное (по JWT)
        BlocProvider(
          create: (_) => FavoriteBloc(sl<RecipeRepository>())
            ..add(FavoriteLoad(recipeId)),
        ),
      ],
      child: _RecipeDetailView(recipeId: recipeId),
    );
  }
}

class _RecipeDetailView extends StatelessWidget {
  final int recipeId;
  const _RecipeDetailView({required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecipeDetailBloc, RecipeDetailState>(
      builder: (context, state) {
        if (state.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.error != null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text('Ошибка: ${state.error}')),
          );
        }
        if (state.data == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final d = state.data!;
        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(
              d.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              // Кнопка «сердце» в AppBar
              BlocBuilder<FavoriteBloc, FavoriteState>(
                builder: (context, fav) {
                  final icon = fav.favorited ? Icons.favorite : Icons.favorite_border;
                  return IconButton(
                    tooltip: fav.favorited ? 'Убрать из избранного' : 'В избранное',
                    onPressed: fav.loading
                        ? null
                        : () => context.read<FavoriteBloc>().add(FavoriteToggle(recipeId)),
                    icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(icon),
                        if (fav.loading)
                          const Positioned(
                            right: -2,
                            top: -2,
                            child: SizedBox(
                              width: 14, height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _Banner(img: d.imageUrl),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (d.cookTimeMin != null)
                            _Chip(icon: Icons.timer, label: '${d.cookTimeMin} мин'),
                          if (d.categoryName != null)
                            _Chip(icon: Icons.category, label: d.categoryName!),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if ((d.description ?? '').isNotEmpty) ...[
                        Text('Описание', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(d.description!),
                        const SizedBox(height: 16),
                      ],
                      Text('Ингредиенты', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      ...d.ingredients.map(
                        (i) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(i.name),
                          subtitle: (i.amountText != null && i.amountText!.isNotEmpty)
                              ? Text(i.amountText!)
                              : ((i.amount != null || (i.unit ?? '').isNotEmpty)
                                  ? Text('${i.amount ?? ''} ${i.unit ?? ''}'.trim())
                                  : null),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (d.steps.isNotEmpty) ...[
                        Text('Шаги приготовления', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        ...d.steps
                            .asMap()
                            .entries
                            .map((e) => _StepTile(n: e.key + 1, text: e.value)),
                      ],
                      const SizedBox(height: 32),
                      // Покажем счётчик избранного (если хочешь)
                      BlocBuilder<FavoriteBloc, FavoriteState>(
                        builder: (context, fav) {
                          return Text(
                            'В избранном у пользователей: ${fav.count}',
                            style: theme.textTheme.bodySmall,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Banner extends StatelessWidget {
  final String? img;
  const _Banner({this.img});

  @override
  Widget build(BuildContext context) {
    final url = _normalizeImageUrl(img);
    if (url == null) {
      return const SizedBox(
        height: 220,
        child: ColoredBox(
          color: Colors.black12,
          child: Center(child: Icon(Icons.image, size: 72)),
        ),
      );
    }
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const ColoredBox(
          color: Colors.black12,
          child: Center(child: Icon(Icons.broken_image, size: 72)),
        ),
      ),
    );
  }

  String? _normalizeImageUrl(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    var s = raw.trim();
    if (s.startsWith('[')) {
      final m = RegExp('(https?:)?//[^\'"\]]+').firstMatch(s);
      if (m != null) s = m.group(0) ?? s;
    }
    if (s.startsWith('//')) s = 'https:$s';
    return s;
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Chip({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

class _StepTile extends StatelessWidget {
  final int n;
  final String text;
  const _StepTile({required this.n, required this.text});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: false,
      leading: CircleAvatar(radius: 14, child: Text('$n')),
      title: Text(text),
      contentPadding: EdgeInsets.zero,
    );
  }
}
