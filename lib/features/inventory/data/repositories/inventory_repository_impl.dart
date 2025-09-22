// features/inventory/data/repositories/inventory_repository_impl.dart
import '../../domain/repositories/inventory_repository.dart';
import '../../domain/entities/inventory_item.dart';
import '../datasources/inventory_remote_ds.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final InventoryRemoteDS _ds;
  InventoryRepositoryImpl(this._ds);

  @override
  Future<List<InventoryItem>> list({int limit = 50, int offset = 0}) async {
    final res = await _ds.list(limit, offset);
    return res.map((m) => m.toEntity()).toList();
  }

  @override
  Future<InventoryItem> add({
    required String name,
    double? quantity,
    String? unit,
    DateTime? expirationDate,
  }) async {
    final body = <String, dynamic>{
      // snake_case, как ждёт бэкенд
      'name': name,
      'quantity': quantity,
      'unit': unit,
      if (expirationDate != null)
        // бэку нужен date, а не datetime: YYYY-MM-DD
        'expiration_date': _dateOnly(expirationDate),
    };
    final m = await _ds.add(body);
    return m.toEntity();
  }

  @override
  Future<InventoryItem> update(
    int productId, {
    double? quantity,
    String? unit,
    DateTime? expirationDate,
  }) async {
    final body = <String, dynamic>{
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (expirationDate != null) 'expiration_date': _dateOnly(expirationDate),
    };
    final m = await _ds.update(productId, body);
    return m.toEntity();
  }

  @override
  Future<void> delete(int productId) => _ds.delete(productId);

  // helper
  String _dateOnly(DateTime dt) => dt.toIso8601String().split('T').first;
}
