import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_nutrition_app/features/fruit/bloc/fruit_event.dart';
import 'package:fruits_nutrition_app/features/fruit/bloc/fruit_state.dart';
import 'package:fruits_nutrition_app/features/fruit/data/datasources/fruit_remote_datasource.dart';

class FruitBloc extends Bloc<FruitEvent, FruitState> {
  final FruitRemoteDatasource remoteDatasource;

  FruitBloc(this.remoteDatasource) : super(FruitInitial()) {
    on<FetchFruitByNameEvent>((event, emit) async {
      emit(FruitLoading());
      try {
        final fruit = await remoteDatasource.getFruitByName(event.name);
        emit(FruitLoaded(fruit));
      } catch (e) {
        emit(FruitError(e.toString()));
      }
    });
  }
}
