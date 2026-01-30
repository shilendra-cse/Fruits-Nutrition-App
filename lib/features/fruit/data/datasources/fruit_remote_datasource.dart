import 'package:fruits_nutrition_app/core/models/fruit_model.dart';
import 'package:fruits_nutrition_app/core/network/dio_client.dart';

class FruitRemoteDatasource {
  Future<FruitModel> getFruitByName(String name) async {
    final response = await DioClient.dio.get('/fruit/$name');

    return FruitModel.fromJson(response.data);
  }
}