import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:http/http.dart' as http;
import 'package:protein_project/models/Product.dart';

class Apiservice {
  static const String baseURL = 'http://10.0.2.2:5126/api';
  static Future<List<Product>> getAllProduct() async {
    final response = await http.get(Uri.parse("${baseURL}/protein/getall"));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      print("data: ${data}");
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception("API EROR : ${response.statusCode}");
    }
  }

  static Future<bool> deleteProduct(Product product) async {
    final response = await http.delete(
      Uri.parse("${baseURL}/Protein?id=${product.id}"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode == 200) {
      print("Mehsul silindi");
      return true;
    } else {
      print("API delete error: ${response.statusCode}");
      throw Exception("API EROR : ${response.statusCode}");
    }
  }
}
