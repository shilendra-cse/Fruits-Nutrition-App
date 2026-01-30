import 'package:fruits_nutrition_app/features/home/bloc/home_bloc.dart';
import 'package:fruits_nutrition_app/features/home/data/datasources/home_remote_datasource.dart';
import 'package:fruits_nutrition_app/features/fruit/bloc/fruit_bloc.dart';
import 'package:fruits_nutrition_app/features/fruit/data/datasources/fruit_remote_datasource.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //Home DataSource
  sl.registerLazySingleton<HomeRemoteDatasource>(() => HomeRemoteDatasource());

  //Home Bloc
  sl.registerFactory<HomeBloc>(() => HomeBloc(sl()));

  //Fruit DataSource
  sl.registerLazySingleton<FruitRemoteDatasource>(() => FruitRemoteDatasource());

  //Fruit Bloc
  sl.registerFactory<FruitBloc>(() => FruitBloc(sl()));
}
