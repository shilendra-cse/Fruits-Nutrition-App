import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_nutrition_app/core/routes/app_routes.dart';
import 'package:fruits_nutrition_app/features/home/bloc/home_bloc.dart';
import 'package:fruits_nutrition_app/features/home/bloc/home_event.dart';
import 'package:fruits_nutrition_app/features/home/bloc/home_state.dart';
import 'package:fruits_nutrition_app/injection_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeBloc>()..add(FetchFruitsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Fruits', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.indigo,
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            //Loading State
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            //Loaded state
            if (state is HomeLoaded) {
              return ListView.builder(
                itemCount: state.fruits.length,
                itemBuilder: (context, index) {
                  final fruit = state.fruits[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    color: Colors.indigo[100],
                    elevation: 0,
                    child: ListTile(
                      title: Text(
                        fruit.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(fruit.family),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.fruit,
                          arguments: fruit.name,
                        );
                      },
                    ),
                  );
                },
              );
            }

            //Error state
            if (state is HomeError) {
              return Center(child: Text(state.error));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
