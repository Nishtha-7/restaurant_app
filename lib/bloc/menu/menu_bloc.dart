import 'package:flutter_bloc/flutter_bloc.dart';
import 'menu_event.dart';
import 'menu_state.dart';
import '../../data/repository/menu_repository.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final MenuRepository repo;
  MenuBloc(this.repo) : super(MenuLoading()) {
    on<LoadMenu>(_load);
    on<ToggleItemAvailability>(_toggle);
    add(LoadMenu());
  }

  Future<void> _load(LoadMenu e, Emitter<MenuState> emit) async {
    emit(MenuLoading());
    try {
      final items = await repo.getMenu();
      emit(MenuLoaded(items));
    } catch (err) {
      emit(MenuError(err.toString()));
    }
  }

  Future<void> _toggle(ToggleItemAvailability e, Emitter<MenuState> emit) async {
    try {
      final items = await repo.toggleAvailability(e.id);
      emit(MenuLoaded(items));
    } catch (err) {
      emit(MenuError(err.toString()));
    }
  }
}
