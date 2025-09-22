import 'package:flutter/material.dart';

import '../../../../core/di/di.dart';
import '../../../inventory/domain/repositories/inventory_repository.dart';

class SelectProductsSheet extends StatefulWidget {
  const SelectProductsSheet();

  @override
  State<SelectProductsSheet> createState() => _SelectProductsSheetState();
}

class _SelectProductsSheetState extends State<SelectProductsSheet> {
  final _selected = <String>{};
  final _controller = TextEditingController();
  List<String> _all = [];
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
  try {
    final repo = sl<InventoryRepository>();
    final items = await repo.list(limit: 200, offset: 0); // <- репозиторий, не Dio

    // предполагаем, что у InventoryItem есть поле name
    final names = items
        .map((e) => e.name)
        .whereType<String>()
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet() // уберём дубли
        .toList()
      ..sort();

    if (!mounted) return;
    setState(() {
      _all = names;
      _loading = false;
    });
  } catch (e) {
    if (!mounted) return;
    setState(() {
      _error = e.toString();
      _loading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final filtered = _controller.text.isEmpty
        ? _all
        : _all.where((n) => n.toLowerCase().contains(_controller.text.toLowerCase())).toList();

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Выберите продукты', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Фильтр по названию…',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(height: 8),
              if (_loading) const Expanded(child: Center(child: CircularProgressIndicator()))
              else if (_error.isNotEmpty) Expanded(child: Center(child: Text('Ошибка: $_error')))
              else Expanded(
                child: ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (_, i) {
                    final name = filtered[i];
                    final checked = _selected.contains(name);
                    return CheckboxListTile(
                      value: checked,
                      title: Text(name),
                      onChanged: (v) {
                        setState(() {
                          if (v == true) _selected.add(name);
                          else _selected.remove(name);
                        });
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Отмена'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _selected.isEmpty
                            ? null
                            : () => Navigator.of(context).pop(_selected.toList()),
                        icon: const Icon(Icons.search),
                        label: const Text('Найти рецепты'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}