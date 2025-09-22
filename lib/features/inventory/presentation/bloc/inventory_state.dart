import 'package:equatable/equatable.dart';
import '../../../../core/network/errors.dart';
import '../../domain/entities/inventory_item.dart';

class InventoryState extends Equatable {
  final bool loading;
  final List<InventoryItem> items;
  final AppFailure? failure;

  const InventoryState({this.loading = false, this.items = const [], this.failure});

  InventoryState copyWith({bool? loading, List<InventoryItem>? items, AppFailure? failure, bool clearFailure = false,}) =>
      InventoryState(loading: loading ?? this.loading, items: items ?? this.items, failure: this.failure);

  @override
  List<Object?> get props => [loading, items, failure];
}
