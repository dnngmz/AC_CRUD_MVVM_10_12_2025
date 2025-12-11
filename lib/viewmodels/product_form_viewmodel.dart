import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductFormViewModel extends ChangeNotifier {
  final ProductService _service = ProductService();

  bool isSaving = false;

  Future<Product?> save(Product product, {bool edit = false}) async {
    isSaving = true;
    notifyListeners();

    Product? result;

    if (edit) {
      result = await _service.updateProduct(product);
    } else {
      result = await _service.createProduct(product);
    }

    isSaving = false;
    notifyListeners();
    return result;
  }
}