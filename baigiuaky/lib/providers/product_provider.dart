import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Product {
  final int id;
  final String title;
  final double price;
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
    );
  }
}

class ProductProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  List<Product> products = [];

  Future<void> getAllProducts() async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    final url = Uri.parse('https://fakestoreapi.com/products');

    try {
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final List<dynamic> data = jsonDecode(res.body);
        products = data.map((e) => Product.fromJson(e)).toList();
      } else {
        errorMessage =
            'Lỗi server (${res.statusCode}): ${res.reasonPhrase ?? ''}';
      }
    } catch (e) {
      errorMessage = 'Lỗi kết nối: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
