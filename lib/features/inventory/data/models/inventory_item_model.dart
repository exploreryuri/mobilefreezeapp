import '../../domain/entities/inventory_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'inventory_item_model.g.dart';

@JsonSerializable()
class InventoryItemModel {
  final int id;
  final String name;
  final double? quantity;
  final String? unit;

  InventoryItemModel({required this.id, required this.name, this.quantity, this.unit});

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$InventoryItemModelToJson(this);

  InventoryItem toEntity() =>
      InventoryItem(id: id, name: name, quantity: quantity, unit: unit);
}
