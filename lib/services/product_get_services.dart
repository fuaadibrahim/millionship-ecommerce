import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:million_ship/model/product_get_model.dart';

class ProductGetServices {
  Future<ProductModel> getProducts() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return ProductModel.fromJson(jsonData);
    } else {
      throw Exception('Failed to load products');
    }
  }
}
