import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  final String baseUrl = "https://fakestoreapi.com/products";

  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Error al obtener productos");
    }
  }

  Future<Product> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode({
        "title": product.title,
        "price": product.price,
        "description": product.description,
        "image": product.image,
        "category": product.category
      }),
      headers: {"Content-Type": "application/json"},
    );

    return Product.fromJson(jsonDecode(response.body));
  }

  Future<Product> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${product.id}"),
      body: jsonEncode({
        "title": product.title,
        "price": product.price,
        "description": product.description,
        "image": product.image,
        "category": product.category
      }),
      headers: {"Content-Type": "application/json"},
    );

    return Product.fromJson(jsonDecode(response.body));
  }

  Future<void> deleteProduct(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}