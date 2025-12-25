import 'package:flutter/material.dart';
import 'package:medical_store_app/components/dialog_box/dialog_box.dart';
import 'package:medical_store_app/components/models/product_model.dart';
import 'package:medical_store_app/components/productdetails/properties.dart';
import 'package:medical_store_app/utilis/color_contraints.dart';

class PaymentSummary extends StatefulWidget {
  final ProductModel product;
  final List<ProductModel> cartItems;
  const PaymentSummary({
    super.key,
    required this.product,
    required this.cartItems,
  });

  @override
  State<PaymentSummary> createState() => _PaymentSummaryState();
}

class _PaymentSummaryState extends State<PaymentSummary> {
  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in widget.cartItems) {
      total += item.price;
    }

    return SizedBox(
      width: 322,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Properties(propertiesText: "Payment Summary"),
          SizedBox(height: 20),
          //  Order total
          _summaryRow("Order Total", "Rs. ${total.toStringAsFixed(2)}"),

          const SizedBox(height: 5),
          _summaryRow("Discount", "- Rs. 10.00"),
          const SizedBox(height: 5),
          _summaryRow("Shipping", "Free"),
          SizedBox(height: 20),

          const Divider(height: 20, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),

              Text(
                "Rs. ${(total - 10).toStringAsFixed(2)}",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ],
          ),
          SizedBox(height: 20), DialogBox(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

Widget _summaryRow(String label, String value) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: TextStyle(fontSize: 14, color: ColorContraints.productTextColor),
      ),
      Text(value, style: TextStyle(fontSize: 14, color: Colors.black)),
    ],
  );
}
