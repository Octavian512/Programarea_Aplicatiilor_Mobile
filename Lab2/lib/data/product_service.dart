import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart';
import '../models/product.dart';

// Service care gestionează citirea datelor din fișierul JSON.
class ProductService {


  static Future<List<Product>> loadProducts() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/data/products.json');
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => Product.fromJson(json)).toList();

    } catch (e) {
      debugPrint("Eroare la citirea/încărcarea produselor din JSON: $e");
      return [];
    }
  }
}
