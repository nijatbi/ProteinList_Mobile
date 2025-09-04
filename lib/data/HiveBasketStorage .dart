// import 'package:hive/hive.dart';
// import 'package:protein_project/models/Basket.dart';
// import 'package:protein_project/models/Product.dart';

// class HiveBasketStorage {
//   final String boxName;
//   late Box<Basket> _box;

//   HiveBasketStorage(this.boxName);

//   Future<void> init() async {
//     _box = await Hive.openBox<Basket>(boxName);
//   }

//   Future<void> addBasket(Basket basket) async {
//     await _box.add(basket);
//   }

//   Future<List<Basket>> getAllBaskets() async {
//     return _box.values.toList();
//   }

//   Future<void> addProductToBasket(Product product) async {
//     final basket = await Hive.box(boxName);
//     if (basket != null) {
//       basket.put();
//     }
//   }

//   Future<void> removeProductFromBasket(Product product) async {
//     final basket = await Hive.openBox<Basket>(boxName);
//     if (basket != null) {
//       basket.delete(product);
//     }
//   }

//   Future<void> clearBasket(int basketKey) async {
//     final basket = _box.get(basketKey);
//     if (basket != null) {
//       basket.clearBasket();
//       await basket.save();
//     }
//   }
// }
