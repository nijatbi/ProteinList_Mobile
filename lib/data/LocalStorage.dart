import 'package:hive/hive.dart';
import 'package:protein_project/models/Product.dart';

abstract class Localstorage {
  Future<List<Product>> GetAll();
  Future<void> DeleteProduct(Product product);
  Future<void> clearList();
  Future<void> addItem(Product item);
  Future<void> addAllItem(List<Product> products);
}

class HiveLocalStorage extends Localstorage {
  final String boxname;
  HiveLocalStorage(this.boxname);

  @override
  Future<void> DeleteProduct(Product product) async {
    final box = await Hive.openBox<Product>(boxname);
    await box.delete(product);
  }

  @override
  Future<List<Product>> GetAll() async {
    final box = await Hive.openBox<Product>(boxname);
    return box.values.toList();
  }

  @override
  Future<void> addItem(Product item) async {
    final box = await Hive.openBox<Product>(boxname);
    await box.add(item);
  }

  @override
  Future<void> clearList() async {
    final box = await Hive.openBox<Product>(boxname);
    await box.clear();
  }

  @override
  Future<void> addAllItem(List<Product> products) async {
    final box = await Hive.openBox<Product>(boxname);
    await box.clear();
    await box.addAll(products);
  }
}
