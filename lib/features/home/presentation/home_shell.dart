// lib/features/home/presentation/home_shell.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../favorites/presentation/pages/favorites_page.dart';
import '../../inventory/presentation/bloc/inventory_event.dart';
import '../../inventory/presentation/pages/inventory_page.dart';
import '../../recipes/presentation/pages/recipes_page.dart';
import '../../inventory/presentation/bloc/inventory_bloc.dart';
import '../../inventory/domain/repositories/inventory_repository.dart';
import '../../../core/di/di.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  // чтобы не пересоздавать провайдеры при каждом build:
  late final _inventoryTab = BlocProvider(
    create: (_) => InventoryBloc(sl<InventoryRepository>())..add(LoadInventory()),
    child: const InventoryPage(),
  );

  // рецепты пока пустые — просто страница-заглушка
  final _recipesTab = const RecipesPage();
  final _favoriteTab = const FavoritesPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          _recipesTab,
          _inventoryTab,
          _favoriteTab
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Рецепты'),
          NavigationDestination(icon: Icon(Icons.kitchen_outlined), selectedIcon: Icon(Icons.kitchen), label: 'Продукты'),
          NavigationDestination(icon: Icon(Icons.star_border), selectedIcon: Icon(Icons.star), label: 'Избранное'),
        ],
      ),
    );
  }
}
