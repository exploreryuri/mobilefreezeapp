import 'package:equatable/equatable.dart';

abstract class InventoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadInventory extends InventoryEvent {}

// class AddInventoryItem extends InventoryEvent {
//   final String name;
//   final double? quantity; final String? unit;
//   AddInventoryItem({required this.name, this.quantity, this.unit});
// }

class DeleteInventoryItem extends InventoryEvent {
  final int id;
  DeleteInventoryItem(this.id);
}

class AddMyProductByName extends InventoryEvent {
  final String name;
  final double? quantity;
  final String? unit;
  final DateTime? expirationDate;
  AddMyProductByName({
    required this.name,
    this.quantity,
    this.unit,
    this.expirationDate,
  });
}
