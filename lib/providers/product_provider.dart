import 'dart:convert';

import 'package:aeth_analytica_mt/models/product_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ProductProvider extends ChangeNotifier {
  List<ProductModel> products = [];
  bool isLoading = false;

  Future fetchProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        products = (data['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      debugPrint("Fetch error: $e");
    }
    isLoading = false;
    notifyListeners();
  }

    Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      fetchProducts();
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(
            'https://dummyjson.com/products/search?q=$query'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        products = (data['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      debugPrint("Search error: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}

