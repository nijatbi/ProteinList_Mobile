import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:protein_project/constant.dart';
import 'package:protein_project/screens/Home.dart';
import 'package:protein_project/screens/ProductList.dart';
import 'package:protein_project/services/ApiService.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController _userNameContoller = TextEditingController();
  TextEditingController _paswordController = TextEditingController();
  var _formKey = GlobalKey<FormState>();
  String? errorMessage;
  bool _obsureText = true;
  @override
  void dispose() {
    _userNameContoller.dispose();
    _paswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,

        padding: EdgeInsets.only(top: 150, left: 20, right: 20),
        child: Column(
          children: [
            Text(
              'Giriş',
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  errorMessage != null
                      ? Container(
                          height: 40,
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              errorMessage.toString(),
                              style: TextStyle(color: Colors.red, fontSize: 15),
                            ),
                          ),
                        )
                      : Container(),

                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Username bos qala bilmez';
                      } else
                        return null;
                    },
                    controller: _userNameContoller,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      hintText: 'Username',
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusColor: Constant.baseColor,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _paswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Pasword bos qala bilmez';
                      } else
                        return null;
                    },
                    obscureText: _obsureText,
                    decoration: InputDecoration(
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            _obsureText = !_obsureText;
                          });
                        },
                        child: Icon(Icons.remove_red_eye),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      hintText: 'Şifrə',
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Constant.baseColor,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusColor: Constant.baseColor,
                    ),
                  ),

                  SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await loginUser();
                        }
                      },
                      child: Text(
                        'Daxil ol',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loginUser() async {
    var uri = Uri.parse('${Apiservice.baseURL}/protein/loginUser');
    var request = http.MultipartRequest('POST', uri);
    request.fields['EmailAdress'] = _userNameContoller.text;
    request.fields['Pasword'] = _paswordController.text;
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      setState(() {
        errorMessage = null;
      });
      print("Giriş uğurlu oldu");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      print(response.body);
      var body = response.body;
      setState(() {
        errorMessage = body;
      });
    }
  }
}
