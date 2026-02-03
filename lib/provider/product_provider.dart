import 'package:flutter/material.dart';
import 'package:productlist/model/product_model.dart';
import 'package:productlist/service/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService service = ProductService();
  bool isLoadingProducts = false;
  List<Product> products = [];

  

  Future<void> getProducts() async {
    isLoadingProducts = true;
    notifyListeners();

    products = await service.fetchProducts();
    print(products.length);

    isLoadingProducts = false;
    notifyListeners();
  }
   Future<void> search(String query) async {
    isLoadingProducts = true;
    notifyListeners();

    products = await service.searchProducts(query);

    isLoadingProducts = false;
    notifyListeners();
  }
}
