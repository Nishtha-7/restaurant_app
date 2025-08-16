import 'package:equatable/equatable.dart';

abstract class MenuEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LoadMenu extends MenuEvent {}
class ToggleItemAvailability extends MenuEvent {
  final String id;
  ToggleItemAvailability(this.id);
  @override
  List<Object?> get props => [id];
}
