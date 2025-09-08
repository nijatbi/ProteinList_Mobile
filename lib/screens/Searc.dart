import 'package:flutter/material.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/models/Product.dart';

class CustomSearchDelegate extends SearchDelegate<Product?> {
  final List<Product> products;
  CustomSearchDelegate(this.products);
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () => query = '',
        icon: Container(
          width: 40, // ikonun ətrafı üçün container
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white, // background color
          ),
          child: const Icon(Icons.clear, size: 20, color: Colors.black),
        ),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return (IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(Icons.arrow_back_ios_new),
    ));
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = products
        .where((x) => x.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    print(results);
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final product = results[index];
        return ListTile(
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: product.imageUrl == null || product.imageUrl.isEmpty
                    ? AssetImage('assets/images/download.png')
                    : NetworkImage(
                            '${Constant.photoUrl}/proteins/${product.imageUrl}',
                          )
                          as ImageProvider,
                fit: BoxFit.contain,
              ),
            ),
          ),
          title: Text(product.name),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggest = products
        .where((x) => x.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return ListView.builder(
      itemCount: suggest.length,
      itemBuilder: (context, index) {
        final product = suggest[index];
        return ListTile(
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: product.imageUrl == null || product.imageUrl.isEmpty
                    ? AssetImage('assets/images/download.png')
                    : NetworkImage(
                            '${Constant.photoUrl}/proteins/${product.imageUrl}',
                          )
                          as ImageProvider,
                fit: BoxFit.contain,
              ),
            ),
          ),
          title: Text(product.name),
        );
      },
    );
  }
}
