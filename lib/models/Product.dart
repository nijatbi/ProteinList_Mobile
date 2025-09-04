import 'package:hive/hive.dart';

part 'Product.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String imageUrl;

  @HiveField(2)
  final int count;

  @HiveField(3)
  final int id;

  Product({
    required this.name,
    required this.imageUrl,
    required this.count,
    required this.id,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] ?? "",
      id: json['id'] ?? 0,
      imageUrl: json['imageUrl'] ?? "",
      count: json['count'] ?? 1,
    );
  }
  @override
  String toString() => '$name (\$$count)';
}
