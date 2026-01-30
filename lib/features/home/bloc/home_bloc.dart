import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_nutrition_app/features/home/bloc/home_event.dart';
import 'package:fruits_nutrition_app/features/home/bloc/home_state.dart';
import 'package:fruits_nutrition_app/features/home/data/datasources/home_remote_datasource.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRemoteDatasource remoteDatasource;

  HomeBloc(this.remoteDatasource) : super(HomeInitial()) {
    //Event Listeners

    //Fetch fruits for home page
    on<FetchFruitsEvent>((event, emit) async {
      emit(HomeLoading());

      try {
        final fruits = await remoteDatasource.getFruits();
        emit(HomeLoaded(fruits));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}
