import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:w03/product_model.dart';

class ApiService {
  static Future<List<Product>> fetchProduct() async {
    final url = Uri.parse('https://6964b1fee8ce952ce1f28be5.mockapi.io/products');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      return jsonData
          .map((item) => Product.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
