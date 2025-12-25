import 'package:flutter/material.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class Category extends StatelessWidget {
  const Category({
    super.key,
    required this.categoryText,
    required this.bgColor,
  });

  final String categoryText;
  final Color bgColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 74,
          height: 120,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                spreadRadius: 1,
                offset: Offset(0, 4),
              ),
            ],
            borderRadius: BorderRadius.circular(70),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: CircleAvatar(backgroundColor: bgColor, radius: 30),
              ),
              SizedBox(height: 10),
              Text(
                categoryText,
                style: TextStyle(fontSize: FontContraints.categoryText),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
