import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobilefreezeapp/core/network/errors.dart';
import 'inventory_event.dart';
import 'inventory_state.dart';
import '../../domain/repositories/inventory_repository.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final InventoryRepository repo;
  InventoryBloc(this.repo) : super(const InventoryState()) {
    // загрузка списка
    on<LoadInventory>((e, emit) async {
      emit(state.copyWith(loading: true, clearFailure: true));
      try {
        final list = await repo.list();
        emit(state.copyWith(loading: false, items: list));
      } catch (e) {
        emit(state.copyWith(loading: false, failure: UnknownFailure(e.toString())));
      }
    });

    // добавление
    on<AddMyProductByName>((e, emit) async {
      try {
        await repo.add(
          name: e.name,
          quantity: e.quantity,
          unit: e.unit,
          expirationDate: e.expirationDate,
        );
        add(LoadInventory()); // перезагрузим список
      } catch (e) {
        emit(state.copyWith(failure: UnknownFailure(e.toString())));
      }
    });

    // удаление
    on<DeleteInventoryItem>((e, emit) async {
      try {
        await repo.delete(e.id);
        add(LoadInventory());
      } catch (e) {
        emit(state.copyWith(failure: UnknownFailure(e.toString())));
      }
    });
  }
}
