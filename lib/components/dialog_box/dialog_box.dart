import 'package:flutter/material.dart';
import 'package:medical_store_app/components/bottom_navigation/bottom_navigation.dart';
import 'package:medical_store_app/screens/product_detail_screen/productdetails.dart'
    as widget;
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class DialogBox extends StatelessWidget {
  const DialogBox({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: const Text(
                "🎉 Congratulations!",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: const Text("Your order has been placed successfully."),
              actions: [
                TextButton(
                  onPressed: () {
                    widget.cartItems.clear();
                    Navigator.of(context).pop(); // close the popup
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) =>
                            BottomNavigationScreen(newProduct: null),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
      style: ElevatedButton.styleFrom(
        minimumSize: Size(330, 45),
        shadowColor: Colors.black,
        backgroundColor: ColorContraints.EyeCareColor,
      ),
      child: Text(
        "Place Order",
        style: TextStyle(
          fontSize: FontContraints.textSize,
          color: Colors.white,
        ),
      ),
    );
  }
}
