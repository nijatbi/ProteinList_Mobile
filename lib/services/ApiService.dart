import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:http_parser/http_parser.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/screens/Home.dart';

class Apiservice {
  static const String baseURL = 'http://10.0.2.2:5126/api';
  static Future<List<Product>> getAllProduct() async {
    final response = await http.get(Uri.parse("${baseURL}/protein/getall"));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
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

  static Future<void> LoginUser(
    String emailAdres,
    String password,
    BuildContext context,
  ) async {
    var uri = Uri.parse('$baseURL/protein/loginUser');
    var request = http.MultipartRequest('POST', uri);
    request.fields['EmailAdress'] = emailAdres;
    request.fields['Pasword'] = password;
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      print('Giris ugurlu oldu');
      // Navigator.pushNamed(context, '/');
    } else {
      print('API error: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception('API error: ${response.statusCode}');
    }
  }

  static Future<void> createProduct(
    File? image,
    String name,
    BuildContext context,
  ) async {
    var uri = Uri.parse('$baseURL/protein/create');
    var request = http.MultipartRequest('POST', uri);

    request.fields['Name'] = name;

    // Şəkil varsa əlavə et
    if (image != null) {
      String ext = path.extension(image.path).toLowerCase();
      String mimeType = 'jpeg';
      if (ext == '.png') mimeType = 'png';

      request.files.add(
        await http.MultipartFile.fromPath(
          'FormFile',
          image.path,
          contentType: MediaType('image', mimeType),
        ),
      );
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      print('Protein yaradıldı');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      print('API error: ${response.statusCode}');
      print('Response body: ${response.body}');
      throw Exception('API error: ${response.statusCode}');
    }
  }
}
