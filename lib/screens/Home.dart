import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:protein_project/constant.dart';
import 'package:protein_project/data/LocalStorage.dart';
import 'package:protein_project/models/Basket.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:protein_project/screens/BasketView.dart';
import 'package:protein_project/screens/ProductItem.dart';
import 'package:protein_project/screens/ProductList.dart';
import 'package:protein_project/screens/Searc.dart';
import 'package:protein_project/services/ApiService.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Widget> widgetOptions = const [Productlist(), BasketView()];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<Storeprovider>(context);
    // API-dən məhsulları çəkmək

    return Scaffold(
      body: widgetOptions[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Basket'),
        ],
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        selectedItemColor: Colors.green,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
