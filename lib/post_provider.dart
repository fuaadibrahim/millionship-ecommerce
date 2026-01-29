import 'package:flutter/material.dart';
import 'package:million_ship/Services/product_get_services.dart';
import 'package:million_ship/model/product_get_model.dart';

class PostProvider extends ChangeNotifier {
  ProductModel? _productModel;
  bool isLoading = false;

  var apiService = ProductGetServices();

  List<Products> get products => _productModel?.products ?? [];

  PostProvider() {
    getProducts();
  }

  Future<void> getProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      _productModel = await apiService.getProducts();
    } catch (e) {
      _productModel = null;
      print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
