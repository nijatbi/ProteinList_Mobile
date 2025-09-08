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

  Future<void> exportBasketToExcel(
    BuildContext context,
    List<Product> products,
  ) async {
    if (products.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Səbət boşdur")));
      return;
    }

    var excel = Excel.createExcel();
    Sheet sheet = excel['Basket'];
    sheet.appendRow(['Məhsul adı', 'Say']);

    for (var product in products) {
      sheet.appendRow([product.name, product.count]);
    }

    Directory? directory;
    if (Platform.isAndroid) {
      directory = await getExternalStorageDirectory();
      directory = Directory('${directory!.path}/Download');
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    final filePath = '${directory.path}/basket.xlsx';
    final file = File(filePath);

    final excelBytes = excel.encode();
    if (excelBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Excel faylı encode alınmadı!")),
      );
      return;
    }

    await file.writeAsBytes(excelBytes, flush: true);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Excel saxlandı: $filePath")));

    print("Excel faylı saxlandı: $filePath");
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
                height: 220,
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          width: double.infinity,
                          height: 100,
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
                              fit: BoxFit.contain,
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
                          onPressed: () async {
                            await productProvider.decreaseProductCount(product);
                          },
                          icon: Icon(Icons.remove, color: Colors.red),
                        ),
                        Container(
                          width: 50,
                          height: 30,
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
                          onPressed: () async {
                            await productProvider.increaseProductCount(product);
                          },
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
        child: products.length > 0
            ? ElevatedButton(
                onPressed: () async {
                  bool granted = await Permission.storage.request().isGranted;
                  if (!granted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Storage icazəsi verilməyib'),
                      ),
                    );
                    return;
                  }

                  await exportBasketToExcel(
                    context,
                    productProvider.basket.products,
                  );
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
              )
            : Container(),
      ),
    );
  }
}
