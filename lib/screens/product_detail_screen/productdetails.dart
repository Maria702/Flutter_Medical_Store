import 'package:flutter/material.dart';
import 'package:medical_store_app/components/models/product_model.dart';
import 'package:medical_store_app/components/productdetails/package_size.dart';
import 'package:medical_store_app/components/productdetails/properties.dart';
import 'package:medical_store_app/components/productdetails/rating.dart';
import 'package:medical_store_app/screens/add_to_cart_screen/add_to_cart.dart';
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class ProductDetails extends StatefulWidget {
  final ProductModel product;
  final List<ProductModel> cartItems;

  const ProductDetails({
    super.key,
    required this.product,
    required this.cartItems,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

List<ProductModel> cartItems = [];
List<ProductModel> addedProducts = [];

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Row(
            children: [
              Icon(Icons.notifications_none_outlined),
              SizedBox(width: 20),
              IconButton(
                icon: Icon(Icons.shopping_bag_outlined),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddToCart(cartItems: cartItems),
                    ),
                  );
                },
              ),
              SizedBox(width: 30),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              SizedBox(height: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "Etiam mollis metus non purus ",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,

                      // color: ColorContraints.blackOpacity,
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 380,
                      height: 178,
                      child: Image.asset(widget.product.image),
                    ),
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Rs.99",
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Rs.${widget.product.price.toStringAsFixed(2)}",
                              ),
                            ],
                          ),

                          SizedBox(height: 3),
                          Column(children: [Text("Etiam mollis ")]),
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.add_box_outlined,
                            color: ColorContraints.EyeCareColor,
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Add to cart",
                            style: TextStyle(
                              color: ColorContraints.EyeCareColor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(height: 3),
                  SizedBox(height: 10),
                  Column(
                    children: [
                      Row(
                        children: [Properties(propertiesText: "Package size")],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 269,
                            height: 68,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                PackageSize(
                                  price: "Rs.106",
                                  pellets: "500",
                                  borderColor: Colors.orangeAccent,
                                  bgColor: Color(0x0fffa41b),
                                  textColor: Colors.orangeAccent,
                                  pelletsColor: Colors.orangeAccent,
                                ),
                                PackageSize(
                                  price: "Rs.106",
                                  pellets: "500",
                                  borderColor: ColorContraints.productBgColor,
                                  bgColor: ColorContraints.productBgColor,
                                  textColor: Colors.black,
                                  pelletsColor: Colors.grey.shade700,
                                ),
                                PackageSize(
                                  price: "Rs.106",
                                  pellets: "500",
                                  borderColor: ColorContraints.productBgColor,
                                  bgColor: ColorContraints.productBgColor,
                                  textColor: Colors.black,
                                  pelletsColor: Colors.grey.shade700,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Properties(propertiesText: "Product Details"),
                            SizedBox(height: 5),
                            Text(
                              widget.product.description,
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorContraints.productTextColor,
                              ),
                            ),
                            SizedBox(height: 20),
                            Properties(propertiesText: "Ingredients"),
                            SizedBox(height: 5),
                            Text(
                              widget.product.ingredients,
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorContraints.productTextColor,
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: [
                                Properties(propertiesText: "Expiry Date"),
                                SizedBox(width: 5),
                                Text(
                                  widget.product.expiryDate,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: ColorContraints.productTextColor,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: [
                                Properties(propertiesText: "Brand Name"),
                                SizedBox(width: 5),
                                Text(
                                  widget.product.brandName,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: ColorContraints.productTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                  SizedBox(height: 30),

                  // rating
                  SizedBox(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text("4.4", style: TextStyle(fontSize: 33)),
                                    Icon(
                                      Icons.star,
                                      color: ColorContraints.ratingColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 15),
                                Text(
                                  "923 Ratings\nand 257 Reviews",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: ColorContraints.productTextColor,
                                  ),
                                ),
                              ],
                            ),
                            // const VerticalDivider(
                            //   color: Color.fromARGB(255, 139, 21, 21),
                            //   thickness: 2,
                            //   indent: 10,
                            //   endIndent: 10,
                            //   width: 20,
                            // ),
                            RatingBreakdown(),
                          ],
                        ),
                        SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 20,
                                  color: Colors.orangeAccent,
                                ),
                                Text(
                                  "4.2",
                                  style: TextStyle(
                                    fontSize: FontContraints.textSize,
                                    color: ColorContraints.productTextColor,
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "05- oct 2020",
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorContraints.productTextColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Properties(propertiesText: "Erric Hoffman"),
                          ],
                        ),

                        SizedBox(height: 5),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Interdum et malesuada fames ac ante ipsum primis in faucibus. Morbi ut nisi odio. Nulla facilisi.Nunc risus massa, gravida id egestas  ",
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorContraints.productTextColor,
                              ),
                              maxLines: 10,
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            cartItems.add(widget.product);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddToCart(cartItems: cartItems),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(330, 45),
                            shadowColor: Colors.black,
                            backgroundColor: ColorContraints.EyeCareColor,
                          ),
                          child: Text(
                            "GO TO CART",
                            style: TextStyle(
                              fontSize: FontContraints.textSize,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 50),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
