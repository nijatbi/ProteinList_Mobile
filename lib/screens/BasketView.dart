import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/models/Basket.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:provider/provider.dart';
import 'package:excel/excel.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class BasketView extends StatefulWidget {
  const BasketView({super.key});

  @override
  State<BasketView> createState() => _BasketViewState();
}

class _BasketViewState extends State<BasketView> {
  late Box<Basket> basketBox;

  Future<bool> requestStoragePermission() async {
    var status = await Permission.storage.status;

    if (!status.isGranted) {
      status = await Permission.storage.request();
    }

    return status.isGranted;
  }

  Future<void> saveBasketToExcel(List<Product> products) async {
    if (products.isEmpty) return;

    var excel = Excel.createExcel();
    Sheet sheet = excel['Basket'];
    sheet.appendRow(['Məhsul adı', 'Say']);

    for (var product in products) {
      sheet.appendRow([product.name, product.count]);
    }

    Directory? directory;

    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download');
      if (!directory.existsSync()) {
        directory = await getExternalStorageDirectory();
      }
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    final file = File('${directory!.path}/basket.xlsx');
    file.createSync(recursive: true);
    file.writeAsBytesSync(excel.encode()!);
  }

  @override
  void initState() {
    super.initState();
    getBasket();
  }

  Future<Basket> getBasket() async {
    final productProvider = context.watch<Storeprovider>();
    return productProvider.basket;
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<Storeprovider>();
    final products = productProvider.basket.products;
    return Scaffold(
      appBar: AppBar(
        title: Text('Mənim səbətim', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Constant.baseColor,
      ),
      body: Consumer<Storeprovider>(
        builder: (context, provider, _) {
          final products = provider.basket.products;

          if (products.isEmpty) {
            return Center(
              child: Text(
                'Səbət boşdur',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            );
          }

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                color: Colors.white,
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          width: double.infinity,
                          height: 250,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image:
                                  product.imageUrl == null ||
                                      product.imageUrl.isEmpty
                                  ? AssetImage('assets/images/download.png')
                                  : NetworkImage(
                                          '${Constant.photoUrl}/proteins/${product.imageUrl}',
                                        )
                                        as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: GestureDetector(
                            onTap: () async {
                              await provider.deleteProductFromBasket(product);
                              setState(() {});
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blueGrey,
                              ),
                              child: Icon(
                                Icons.delete,
                                size: 25,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.remove, color: Colors.red),
                        ),
                        Container(
                          width: 60,
                          height: 40,
                          // decoration: BoxDecoration(
                          //   border: Border.all(width: 1, color: Colors.grey),
                          // ),
                          child: Center(
                            child: Text(
                              "${product.count}",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.add, color: Colors.green),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),

      bottomNavigationBar: Container(
        height: 50,
        margin: EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () async {
            bool granted = await requestStoragePermission();
            if (!granted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Storage icazəsi verilməyib')),
              );
              return;
            }

            // Excel yaratmaq funksiyasını çağır
            await saveBasketToExcel(products);

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Excel saxlandı')));
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          child: Text(
            'Sifarişi rəsmiləşdir',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
