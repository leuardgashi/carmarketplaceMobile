import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/car_listing.dart';

class CarListingService {
  static const _baseUrl = 'http://192.168.200.250:8888/api/CarListing';

  Future<List<CarListing>> fetchCarListings({
    int page = 1,
    int pageSize = 10,
  }) async {
    final response = await http.get(
      Uri.parse('$_baseUrl?page=$page&pageSize=$pageSize'),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => CarListing.fromJson(json)).toList();
    }
    throw Exception('Failed to load car listings');
  }
}
