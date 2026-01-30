import 'package:equatable/equatable.dart';
import 'package:fruits_nutrition_app/core/models/fruit_model.dart';


abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<FruitModel> fruits;

  HomeLoaded(this.fruits);

  @override
  List<Object?> get props => [fruits];
}

class HomeError extends HomeState {
  final String error;

  HomeError(this.error);

  @override
  List<Object?> get props => [error];
}
