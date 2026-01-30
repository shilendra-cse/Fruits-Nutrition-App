import 'package:equatable/equatable.dart';

abstract class FruitEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchFruitByNameEvent extends FruitEvent {
  final String name;

  FetchFruitByNameEvent(this.name);

  @override
  List<Object?> get props => [name];
}