import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductService {
  static http.Client? _client;
  
  static void setClient(http.Client client) {
    _client = client;
  }

  static Future<List<Product>> fetchProducts() async {
    final client = _client ?? http.Client();
    final response = await client.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

		if (response.statusCode == 200) {
			final List<dynamic> jsonData = json.decode(response.body) as List<dynamic>;
			return jsonData
					.map((product) => Product.fromJson(product as Map<String, dynamic>))
					.toList();
		} else {
			throw Exception('Failed to load products');
		}
	}
}