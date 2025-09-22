import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/di.dart';
import '../../domain/repositories/inventory_repository.dart';
import '../bloc/inventory_bloc.dart';
import '../bloc/inventory_event.dart';
import '../bloc/inventory_state.dart';
import '../widgets/add_product_sheet.dart';
import '../widgets/error_listener.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InventoryBloc(sl<InventoryRepository>())..add(LoadInventory()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Мой холодильник')),
        body: BlocConsumer<InventoryBloc, InventoryState>(
          listener: (context, state) {
            final f = state.failure;
            if (f != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(f.message),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.items.isEmpty && !state.loading) {
              return EmptyWithRetry(onRetry: () {
                context.read<InventoryBloc>().add(LoadInventory());
              });
            }
            return Stack(
      children: [
        RefreshIndicator(
          onRefresh: () async {
            context.read<InventoryBloc>().add(LoadInventory());
          },
          child: ListView.builder(
            itemCount: state.items.length,
            itemBuilder: (itemCtx, i) {
              final it = state.items[i];
              return Dismissible(
                key: ValueKey(it.id),
                background: Container(color: Colors.red),
                onDismissed: (_) => itemCtx
                    .read<InventoryBloc>()
                    .add(DeleteInventoryItem(it.id)),
                child: ListTile(
                  title: Text(it.name),
                  subtitle: Text('${it.quantity ?? '-'} ${it.unit ?? ''}'),
                ),
              );
            },
          ),
        ),

        // Тонкий индикатор загрузки — не перекрывает список
        if (state.loading)
          const Positioned(
            top: 0, left: 0, right: 0,
            child: LinearProgressIndicator(minHeight: 2),
          ),

        // Небольшой inline-баннер, если хочется оставить в UI (не обязательно)
        if (state.failure != null)
          const Positioned(
            bottom: 12, left: 12, right: 12,
            child: InlineErrorBanner(),
          ),
      ],
    );
          },
        ),
        // ВАЖНО: берем контекст ниже BlocProvider
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: ctx,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => BlocProvider.value(
                  value: ctx.read<InventoryBloc>(), // пробрасываем тот же bloc внутрь окна
                  child: const AddProductSheet(),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}

