import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Lấy danh sách món ăn ngẫu nhiên
  static Future<List<Meal>> getRandomMeals({int count = 10}) async {
    try {
      List<Meal> meals = [];

      // Gọi API nhiều lần để lấy nhiều món (vì API random chỉ trả về 1 món)
      for (int i = 0; i < count; i++) {
        final response = await http
            .get(Uri.parse('$baseUrl/random.php'))
            .timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          if (data['meals'] != null && data['meals'].isNotEmpty) {
            meals.add(Meal.fromJson(data['meals'][0]));
          }
        } else {
          throw Exception('Lỗi server: ${response.statusCode}');
        }
      }

      return meals;
    } catch (e) {
      throw Exception('Không thể tải dữ liệu: $e');
    }
  }

  // Tìm kiếm món ăn theo tên
  static Future<List<Meal>> searchMeals(String query) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/search.php?s=$query'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['meals'] == null) return [];

        return (data['meals'] as List)
            .map((json) => Meal.fromJson(json))
            .toList();
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể tìm kiếm: $e');
    }
  }
}
