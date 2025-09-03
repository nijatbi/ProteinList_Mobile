import 'package:flutter/material.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:protein_project/services/ApiService.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    // API-dən məhsulları çəkmək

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
          Icon(Icons.search, size: 25, color: Colors.white),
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

                return Dismissible(
                  key: ValueKey(product.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) async {
                    await productProvider.deleteProduct(product);
                    setState(() {});

                    print('${product.name} silindi');
                  },
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image:
                              product.imageUrl == null ||
                                  product.imageUrl.isEmpty
                              ? const AssetImage('assets/images/download.png')
                                    as ImageProvider
                              : NetworkImage(
                                  '${Constant.photoUrl}/proteins/${product.imageUrl}',
                                ),
                        ),
                      ),
                    ),
                    title: Text(product.name),
                    trailing: IconButton(
                      icon: Icon(Icons.shopping_basket_rounded),
                      onPressed: () async {
                        // print('${product.name} basketə əlavə edildi');
                      },
                    ),
                  ),
                );
              },
              itemCount: productProvider.products.length,
            ),
    );
  }

  // Widget buildProductItem(
  //   Product product,
  //   int index,
  //   VoidCallback deleteFunction,
  // ) {
  //   }
}
