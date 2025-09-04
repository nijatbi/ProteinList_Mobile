import 'package:protein_project/models/Product.dart';
import 'package:hive/hive.dart';
part 'Basket.g.dart';

@HiveType(typeId: 1)
class Basket extends HiveObject {
  @HiveField(0)
  final DateTime createdTime;
  @HiveField(1)
  final List<Product> products;

  Basket({required this.createdTime, List<Product>? products})
    : products = products ?? [];

  void addProduct(Product product) {
    products.add(product);
  }

  void removeProduct(Product product) {
    products.remove(product);
  }

  void clearBasket() {
    products.clear();
  }

  @override
  String toString() => '$createdTime (\$$products)';
}
