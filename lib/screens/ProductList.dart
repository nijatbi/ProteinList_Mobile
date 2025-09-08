import 'package:flutter/material.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:protein_project/screens/ProductItem.dart';
import 'package:protein_project/screens/Searc.dart';
import 'package:provider/provider.dart';

class Productlist extends StatefulWidget {
  const Productlist({super.key});

  @override
  State<Productlist> createState() => _ProductlistState();
}

class _ProductlistState extends State<Productlist> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final storeProvider = Provider.of<Storeprovider>(context, listen: false);
      storeProvider.fetchProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<Storeprovider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Constant.baseColor,
        title: Text(
          'Protein Shop',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              showSearch(
                context: context,
                delegate: CustomSearchDelegate(productProvider.products ?? []),
              );
            },
            child: Icon(Icons.search, size: 25, color: Colors.white),
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/create');
            },
            child: Container(
              child: Text(
                '+',
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: productProvider.loading
          ? CircularProgressIndicator()
          : ListView.builder(
              itemBuilder: (context, index) {
                final product = productProvider.products[index];

                return Productitem(product: product);
              },
              itemCount: productProvider.products.length,
            ),
    );
  }
}
