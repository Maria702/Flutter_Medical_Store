import 'package:flutter/material.dart';

class AddProductList extends StatelessWidget {
  final String productTitle;
  final TextEditingController controller;

  AddProductList({
    super.key,
    required this.productTitle,
    required this.controller,
  });
  final TextEditingController textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: productTitle,
          border: OutlineInputBorder(),
        ),
        onChanged: (text) {
          print('Text changed: $text');
        },
      ),
    );
  }
}
