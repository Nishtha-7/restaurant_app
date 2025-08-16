import 'package:equatable/equatable.dart';
import '../../data/models/menu_item_model.dart';

abstract class MenuState extends Equatable {
  @override
  List<Object?> get props => [];
}
class MenuLoading extends MenuState {}
class MenuLoaded extends MenuState {
  final List<MenuItemModel> items;
  MenuLoaded(this.items);
  @override
  List<Object?> get props => [items];
}
class MenuError extends MenuState {
  final String message;
  MenuError(this.message);
  @override
  List<Object?> get props => [message];
}
