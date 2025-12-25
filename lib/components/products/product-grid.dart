import 'package:flutter/material.dart';
import 'package:medical_store_app/components/models/product_model.dart';
import 'package:medical_store_app/screens/product_detail_screen/productdetails.dart';
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';
import 'dart:io';

class ProductGrid extends StatefulWidget {
  final ProductModel product;
  final List<ProductModel> cartItems;
  const ProductGrid({
    super.key,
    required this.product,
    required this.cartItems,
  });

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  bool isHover = false;

  void _goToDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetails(
          product: widget.product,
          cartItems: widget.cartItems,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _goToDetails(),
      child: Column(
        children: [
          Container(
            width: 165,
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10,
                  spreadRadius: 1,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: Align(
              alignment: Alignment.topLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 165,
                    height: 147,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: ColorContraints.productBgColor,

                      image: DecorationImage(
                        image: widget.product.image.startsWith("assets/")
                            ? AssetImage(widget.product.image)
                            : FileImage(File(widget.product.image))
                                  as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              onEnter: (_) => setState(() => isHover = true),
                              onExit: (_) => setState(() => isHover = false),
                              child: InkWell(
                                onTap: _goToDetails,
                                child: SizedBox(
                                  width: 140,
                                  child: Text(
                                    widget.product.title,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Column(
                          children: [
                            Text(
                              "Rs. ${widget.product.price}",
                              style: TextStyle(
                                fontSize: FontContraints.textSize,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: 42,
                              height: 22,
                              decoration: BoxDecoration(
                                color: ColorContraints.ratingColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  bottomLeft: Radius.circular(20),
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.white,
                                      size: 15,
                                    ),
                                    Text(
                                      "2",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
