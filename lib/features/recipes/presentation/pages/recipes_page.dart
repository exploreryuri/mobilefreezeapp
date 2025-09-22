import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/di.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';
import '../widgets/purpose_cards.dart';
import '../widgets/search_with_filter.dart';
import '../widgets/select_product.dart';
import 'recipe_detail_page.dart';
import '../widgets/recipe_card.dart'; // <— ваш виджет карточки

class RecipesPage extends StatelessWidget {
  const RecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecipeBloc(sl<RecipeRepository>())..add(LoadRecipes()),
      child: const _RecipesView(),
    );
  }
}

class _RecipesView extends StatefulWidget {
  const _RecipesView();

  @override
  State<_RecipesView> createState() => _RecipesViewState();
}

class _RecipesViewState extends State<_RecipesView> {
  final _scroll = ScrollController();
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() {
    final bloc = context.read<RecipeBloc>();
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 600) {
      bloc.add(LoadMoreRecipes());
    }
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  int _cols(double w) {
    if (w >= 1280) return 5;
    if (w >= 1024) return 4;
    if (w >= 768)  return 3;
    if (w >= 520)  return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        titleSpacing: 16,          // отступ слева
        toolbarHeight: 96,         // высота верхней части (первая строка)
        title: Text(
          'Привет, User!',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(26), // высота второй строки
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
              child: Text(
                'Чтобы вы хотели сегодня приготовить?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Padding(
          //   padding: const EdgeInsets.all(12),
          //   child: Row(
          //     children: [
          //       Expanded(
          //         child: TextField(
          //           controller: _searchCtrl,
          //           decoration: const InputDecoration(
          //             prefixIcon: Icon(Icons.search),
          //             hintText: 'Поиск рецептов…',
          //             border: OutlineInputBorder(),
          //           ),
          //           onSubmitted: (q) =>
          //               context.read<RecipeBloc>().add(LoadRecipes(query: q.isEmpty ? null : q)),
          //         ),
          //       ),
          //       const SizedBox(width: 8),
          //       IconButton(
          //         icon: const Icon(Icons.filter_list),
          //         tooltip: 'Поиск по продуктам',
          //         onPressed: () async {
          //           final selected = await showModalBottomSheet<List<String>>(
          //             context: context,
          //             isScrollControlled: true,
          //             builder: (_) => const SelectProductsSheet(), // <-- твой виджет выбора продуктов
          //           );
          //           if (selected != null && selected.isNotEmpty) {
          //             context.read<RecipeBloc>().add(SearchByIngredients(selected));
          //           }
          //         },
          //       ),
          //     ],
          //   ),
          // ),
          SizedBox(height: 20),
          SearchWithFilter(
            controller: _searchCtrl,
            onChanged: (q) => context.read<RecipeBloc>().add(LoadRecipes(query: q)),
            onFilterTap: () async {
              final selected = await showModalBottomSheet<List<String>>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const SelectProductsSheet(), // <-- твой виджет выбора продуктов
              );
              if (selected != null && selected.isNotEmpty) {
                context.read<RecipeBloc>().add(SearchByIngredients(selected));
              }
            }
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Категории', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const PurposeCards(),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Подборка рецептов', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<RecipeBloc, RecipeState>(
              builder: (context, state) {
                if (state.loading && state.items.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.error != null && state.items.isEmpty) {
                  return Center(child: Text('Ошибка: ${state.error}'));
                }
                if (state.items.isEmpty) {
                  return const Center(child: Text('Ничего не найдено'));
                }

                return LayoutBuilder(
                  builder: (ctx, cons) {
                    final cols = _cols(cons.maxWidth);
                    return Stack(
                      children: [
                        GridView.builder(
                          controller: _scroll,
                          // padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            // mainAxisSpacing: 12,
                            // crossAxisSpacing: 12,
                            // childAspectRatio: 3 / 4,
                          ),
                          itemCount: state.items.length,
                          itemBuilder: (_, i) {
                            final r = state.items[i];
                            return RecipeCard(
                              recipe: r,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => RecipeDetailPage(recipeId: r.id),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                        if (state.loadingMore)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 8,
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surface
                                      .withOpacity(.95),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(blurRadius: 8, color: Colors.black26)
                                  ],
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(width: 8),
                                    CircularProgressIndicator(strokeWidth: 2),
                                    SizedBox(width: 12),
                                    Text('Загружаем ещё…'),
                                    SizedBox(width: 8),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
