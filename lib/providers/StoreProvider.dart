import 'package:flutter/material.dart';
import 'package:protein_project/data/LocalStorage.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/services/ApiService.dart';

class Storeprovider extends ChangeNotifier {
  List<Product> products = [];
  bool isLoading = false;

  final HiveLocalStorage _localStorage = HiveLocalStorage('productList');

  bool get loading => isLoading;
  Future<void> fetchProduct() async {
    notifyListeners();
    try {
      final data = await Apiservice.getAllProduct();
      products.clear();

      products.addAll(data);
      await _localStorage.addAllItem(data);
      print("data: ${products}");
    } catch (e) {
      print("Error fetching products: $e");
      final localData = await _localStorage.GetAll();
      products = localData;
    }

    notifyListeners();
  }

  Future<void> deleteProduct(Product product) async {
    bool isDeleted = await Apiservice.deleteProduct(product);
    print('mehsul silindi : ${isDeleted}');
    if (isDeleted) {
      products.removeWhere((x) => x.id == product.id);
      final localData = await _localStorage.GetAll();
      localData.removeWhere((product) => product.id == product.id);
      await _localStorage.addAllItem(localData);
      notifyListeners();
    }
  }
}
