import 'package:flutter/material.dart';
import 'package:medical_store_app/components/models/product_model.dart';

class AdCartItem extends StatelessWidget {
  const AdCartItem({super.key, required this.product, required this.onRemove});
  final ProductModel product;
  final VoidCallback onRemove;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      height: 130,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade200,
            ),
            child: Image.asset(product.image, fit: BoxFit.cover),
          ),

          const SizedBox(width: 12),

          // 📝 Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  product.title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  "bottle of 500 pellets",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                SizedBox(height: 10),
                Text(
                  "Rs. ${product.price}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),

          // Cancel Icon
          Column(
            children: [
              IconButton(
                onPressed: onRemove,
                icon: const Icon(
                  Icons.cancel_outlined,
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
