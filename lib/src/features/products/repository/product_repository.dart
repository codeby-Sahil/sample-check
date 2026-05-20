import 'dart:convert';
import 'dart:io';

import 'package:dululu/src/features/products/model/product.dart';

class ProductRepository {
  ProductRepository({HttpClient? client}) : _client = client ?? HttpClient();

  final HttpClient _client;

  Future<List<Product>> fetchProducts() async {
    final request = await _client.getUrl(
      Uri.parse('https://dummyjson.com/products'),
    );
    final response = await request.close();

    if (response.statusCode != HttpStatus.ok) {
      throw const ProductException('Failed to load products.');
    }

    final responseBody = await response.transform(utf8.decoder).join();
    final decoded = jsonDecode(responseBody) as Map<String, dynamic>;
    final productsJson = decoded['products'] as List<dynamic>? ?? <dynamic>[];

    return productsJson
        .map((product) => Product.fromJson(product as Map<String, dynamic>))
        .toList();
  }
}

class ProductException implements Exception {
  const ProductException(this.message);

  final String message;

  @override
  String toString() => message;
}
