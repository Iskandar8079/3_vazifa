import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shopping_cart_getx/models/product_model.dart';

class ApiService {
  static const String baseUrl = "https://api.escuelajs.co/api/v1/products";

  static Future<List<Product>> fetchProducts() async {
    final result = await http.get(Uri.parse(baseUrl));
    if (result.statusCode == 200) {
      List data = jsonDecode(result.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception("xatolik");
    }
  }
}
