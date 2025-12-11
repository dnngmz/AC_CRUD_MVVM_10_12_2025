import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductListViewModel extends ChangeNotifier {
  final ProductService _service = ProductService();

  bool isLoading = false;
  List<Product> products = [];

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      products = await _service.getProducts();
    } catch (e) {
      debugPrint("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> delete(int id) async {
    await _service.deleteProduct(id);
    products.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  void addProduct(Product product) {
    products.add(product);
    notifyListeners();
  }

  void updateProductInList(Product product) {
    final index = products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      products[index] = product;
      notifyListeners();
    }
  }
}