import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:protein_project/data/LocalStorage.dart';
import 'package:protein_project/models/Basket.dart';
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

  Basket basket = Basket(createdTime: DateTime.now());
  Future<void> loadBasket() async {
    final box = Hive.box<Basket>('basketProducts');
    if (box.containsKey('main')) {
      basket = box.get('main')!;
    } else {
      basket = Basket(createdTime: DateTime.now());
      await box.put('main', basket);
    }
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    basket.addProduct(product);
    await basket.save();
    notifyListeners();
  }

  bool isProductInBasket(Product product) {
    return basket.products.any((p) => p.id == product.id);
  }

  Future<void> deleteProductFromBasket(Product product) async {
    basket.removeProduct(product);
    notifyListeners();

    await basket.save();
    notifyListeners();
  }

  Future<void> increaseProductCount(Product product) async {
    product.count += 1;
    notifyListeners();
    await product.save();

    await basket.save();
    notifyListeners();
  }

  Future<void> decreaseProductCount(Product product) async {
    product.count -= 1;
    if (product.count == 0) {
      await deleteProductFromBasket(product);
      notifyListeners();
    }
    notifyListeners();
    await product.save();

    await basket.save();
    notifyListeners();
  }
}
