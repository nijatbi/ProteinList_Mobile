import 'package:flutter/material.dart';
import 'package:protein_project/screens/Home.dart';
import 'package:protein_project/screens/Login.dart';
import 'package:protein_project/screens/create.dart';

class RouteGenerator {
  static Route<dynamic> routeGenerator(RouteSettings settins) {
    switch (settins.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => HomePage());
      case '/create':
        return MaterialPageRoute(builder: (context) => CreateProduct());

      case '/login':
        return MaterialPageRoute(builder: (context) => Login());

      default:
        return MaterialPageRoute(builder: (context) => HomePage());
    }
  }
}
