import 'package:dio/dio.dart';
import 'package:productlist/model/product_model.dart';

class ProductService {
  Dio dio = Dio();

  Future<List<Product>> fetchProducts() async {
    final response = await dio.get('https://dummyjson.com/products');
    List myProducts = response.data['products'];
    return myProducts.map((e) => Product.fromJson(e)).toList();
  }

    Future<List<Product>> searchProducts(String query) async {
    final response = await dio.get(
      'https://dummyjson.com/products/search?q=$query',
    );

    return (response.data['products'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
  }

    Future<Product> getProductDetails(int id) async {
    final response =
        await dio.get('https://dummyjson.com/products/$id');

    return Product.fromJson(response.data);
  }
}