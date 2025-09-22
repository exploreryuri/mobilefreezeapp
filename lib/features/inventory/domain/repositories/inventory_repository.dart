import '../entities/inventory_item.dart';

abstract class InventoryRepository {
  Future<List<InventoryItem>> list({int limit, int offset});
  Future<InventoryItem> add({
    required String name,
    double? quantity,
    String? unit,
    DateTime? expirationDate,
  });
  Future<InventoryItem> update(
    int productId, {
    double? quantity,
    String? unit,
    DateTime? expirationDate,
  });
  Future<void> delete(int id);
}
