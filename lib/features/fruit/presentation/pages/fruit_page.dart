import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart';
import '../../../../core/models/fruit_model.dart';
import '../../bloc/fruit_bloc.dart';
import '../../bloc/fruit_event.dart';
import '../../bloc/fruit_state.dart';

class FruitPage extends StatelessWidget {
  final String fruitName;

  const FruitPage({super.key, required this.fruitName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<FruitBloc>()..add(FetchFruitByNameEvent(fruitName)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(fruitName),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: BlocBuilder<FruitBloc, FruitState>(
          builder: (context, state) {
            if (state is FruitLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is FruitLoaded) {
              final FruitModel fruit = state.fruit;

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fruit.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text('Family: ${fruit.family}'),
                    Text('Order: ${fruit.order}'),
                    Text('Genus: ${fruit.genus}'),

                    const SizedBox(height: 30),

                    const Text(
                      'Nutrition',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Text('Calories: ${fruit.nutritions.calories}'),
                    Text('Fat: ${fruit.nutritions.fat}'),
                    Text('Sugar: ${fruit.nutritions.sugar}'),
                    Text('Carbs: ${fruit.nutritions.carbohydrates}'),
                    Text('Protein: ${fruit.nutritions.protein}'),
                  ],
                ),
              );
            }

            if (state is FruitError) {
              return Center(child: Text(state.message));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
