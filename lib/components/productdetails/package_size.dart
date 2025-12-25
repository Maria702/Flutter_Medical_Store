import 'package:flutter/material.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class PackageSize extends StatelessWidget {
  const PackageSize({
    super.key,
    required this.price,
    required this.pellets,
    required this.borderColor,
    required this.bgColor,
    required this.textColor,
    required this.pelletsColor,
  });
  final String price;
  final String pellets;
  final Color borderColor;
  final Color bgColor;
  final Color textColor;
  final Color pelletsColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 70,
      decoration: BoxDecoration(
        color: bgColor,
        // color: Color(0xfFFA41B),
        border: Border.all(color: borderColor, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              price,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: FontContraints.textSize,
              ),
            ),
            Text(
              " $pellets pellets",

              style: TextStyle(
                color: pelletsColor,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
