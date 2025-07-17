import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/car_image.dart';

class CarImageService {
  static const _baseUrl = 'http://192.168.200.250:8888/api/CarImage';

  Future<List<CarImage>> fetchImagesForCar(int carId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl?page=1&pageSize=100'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data
          .map((json) => CarImage.fromJson(json))
          .where((img) => img.carId == carId)
          .toList();
    }
    throw Exception('Failed to load car images');
  }
}
