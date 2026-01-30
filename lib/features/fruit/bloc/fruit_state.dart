import 'package:equatable/equatable.dart';
import 'package:fruits_nutrition_app/core/models/fruit_model.dart';

class FruitState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FruitInitial extends FruitState {}

class FruitLoading extends FruitState {}

class FruitLoaded extends FruitState {
  final FruitModel fruit;

  FruitLoaded(this.fruit);

  @override
  List<Object?> get props => [fruit];
}

class FruitError extends FruitState {
  final String message;

  FruitError(this.message);

  @override
  List<Object?> get props => [message];
}