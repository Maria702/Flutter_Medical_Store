import 'package:flutter/material.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class Properties extends StatelessWidget {
  const Properties({super.key, required this.propertiesText});
  final String propertiesText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          propertiesText,

          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: FontContraints.textSize,
          ),
        ),
      ],
    );
  }
}
