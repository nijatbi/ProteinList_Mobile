import 'package:flutter/material.dart';
import 'package:protein_project/data/LocalStorage.dart';
import 'package:protein_project/models/Basket.dart';
import 'package:protein_project/models/Product.dart';
import 'package:protein_project/providers/StoreProvider.dart';
import 'package:protein_project/route.dart';
import 'package:protein_project/screens/BasketView.dart';
import 'package:protein_project/screens/Home.dart';
import 'package:protein_project/screens/Login.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

final locator = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(BasketAdapter());

  await Hive.deleteBoxFromDisk('productList');
  await Hive.deleteBoxFromDisk('basketProducts');

  await Hive.openBox<Product>('productList');
  await Hive.openBox<Basket>('basketProducts');

  setup();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Storeprovider())],
      child: MyApp(),
    ),
  );
}

void setup() {
  locator.registerSingleton<Localstorage>(HiveLocalStorage("productList"));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Protein Shop',
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: RouteGenerator.routeGenerator,
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<Widget> widgetOptions = const [HomePage(), BasketView(), Login()];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favourite',
            ),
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
        body: widgetOptions[_currentIndex],
      ),
    );
  }
}
