import 'package:flutter/material.dart';
import 'package:medical_store_app/components/payment_summary/payment_summary.dart';
import 'package:medical_store_app/screens/product_detail_screen/productdetails.dart';
import '../../components/models/product_model.dart';
import '../../components/cart_item_list_section/cart_item_list_section.dart';

class AddToCart extends StatefulWidget {
  final List<ProductModel> cartItems;
  List<ProductModel> globalCart = [];

  AddToCart({super.key, required this.cartItems});

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Your cart")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: widget.cartItems.isEmpty
            ? const Center(
                child: Text(
                  "Your cart is empty",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              )
            : Column(
                children: [
                  Text(
                    "${widget.cartItems.length} ${widget.cartItems.length == 1 ? "Item" : "Items"} in your cart",
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: widget.cartItems.length,
                      itemBuilder: (_, index) {
                        final product = widget.cartItems[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: AdCartItem(
                            product: product,

                            onRemove: () {
                              setState(() {
                                cartItems.removeAt(index);
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  Column(
                    children: [
                      PaymentSummary(
                        product: widget.cartItems.first,
                        cartItems: widget.cartItems,
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
