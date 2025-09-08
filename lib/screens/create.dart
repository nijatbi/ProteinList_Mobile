import 'dart:io';

import 'package:flutter/material.dart';
import 'package:protein_project/constant.dart';
import 'package:image_picker/image_picker.dart';
import 'package:protein_project/services/ApiService.dart';

class CreateProduct extends StatefulWidget {
  const CreateProduct({super.key});

  @override
  State<CreateProduct> createState() => _CreateProductState();
}

class _CreateProductState extends State<CreateProduct> {
  TextEditingController _titleController = TextEditingController();
  var _formKey = GlobalKey<FormState>();
  File? _image;

  final picker = ImagePicker();

  Future<void> pickImageFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    } else {
      print('No image selected.');
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Constant.baseColor,
        title: Text(
          'Məhsul yarat',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              Center(
                child: GestureDetector(
                  onTap: () {
                    pickImageFromGallery();
                  },
                  child: ClipOval(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey),
                        shape: BoxShape.circle,
                        // image: DecorationImage(
                        //   image: AssetImage('assets/images/download.png'),
                        //   fit: BoxFit.cover,!
                        // ),
                      ),
                      child: _image == null
                          ? Icon(
                              Icons.photo,
                              size: 40,
                              color: Colors.lightBlueAccent,
                            )
                          : Image.file(_image!, fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextFormField(
                  controller: _titleController,
                  validator: (value) {
                    if (value!.length < 4) {
                      return 'Mehsulun adi minimum 4 simvol olmalidir';
                    } else if (value!.isEmpty) {
                      return 'Ad hissesini bos qoyma';
                    } else
                      return null;
                  },
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Constant.baseColor,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: 'Məhsulun adı',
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
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Constant.baseColor,
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          await Apiservice.createProduct(
                            _image,
                            _titleController.text,
                            context,
                          );
                          setState(() {});
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Xəta baş verdi: $e')),
                          );
                        }
                      }
                    },
                    child: Text(
                      'Məhsulu yarat',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
