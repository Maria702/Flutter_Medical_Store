import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_store_app/components/add_product_list/add_product_list.dart';
import 'package:medical_store_app/components/bottom_navigation/bottom_navigation.dart';
import 'package:medical_store_app/components/models/product_model.dart'; // ✅ Missing import added
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class AddProduct extends StatefulWidget {
  AddProduct({super.key});
  final TextEditingController titleController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  File? _image;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No image selected")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Add Product"),
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BottomNavigationScreen(newProduct: null),
              ),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AddProductList(
              productTitle: "Title",
              controller: widget.titleController,
            ),
            AddProductList(
              productTitle: "Price",
              controller: widget.priceController,
            ),
            GestureDetector(
              onTap: pickImage,
              child: Container(
                width: 350,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                  image: _image != null
                      ? DecorationImage(
                          image: FileImage(_image!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _image == null
                    ? const Center(child: Text("Tap to select image"))
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (widget.titleController.text.isEmpty ||
                    widget.priceController.text.isEmpty ||
                    _image == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all fields")),
                  );
                  return;
                }

                final newProduct = ProductModel(
                  title: widget.titleController.text,
                  image: _image!.path, // corrected field name
                  price: double.parse(
                    widget.priceController.text,
                  ), // convert string → double
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        BottomNavigationScreen(newProduct: newProduct),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(330, 45),
                shadowColor: Colors.black,
                backgroundColor: ColorContraints.EyeCareColor,
              ),
              child: Text(
                "Continue",
                style: TextStyle(
                  fontSize: FontContraints.textSize,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
