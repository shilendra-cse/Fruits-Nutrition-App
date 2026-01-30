import 'package:fruits_nutrition_app/core/network/dio_client.dart';
import 'package:fruits_nutrition_app/core/models/fruit_model.dart';

class HomeRemoteDatasource {
  Future<List<FruitModel>> getFruits() async {
    final response = await DioClient.dio.get('/fruit/all');
    
    final List data  = response.data;
    
    return data.map((fruit) => FruitModel.fromJson(fruit)).toList();  
  }
}