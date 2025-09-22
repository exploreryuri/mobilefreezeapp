import 'package:equatable/equatable.dart';

class InventoryItem extends Equatable {
  final int id;
  final String name;
  final double? quantity;
  final String? unit;

  const InventoryItem({required this.id, required this.name, this.quantity, this.unit});

  @override
  List<Object?> get props => [id, name, quantity, unit];
}
