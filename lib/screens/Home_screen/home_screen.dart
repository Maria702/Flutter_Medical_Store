import 'package:flutter/material.dart';
import 'package:medical_store_app/components/category/category.dart';
import 'package:medical_store_app/components/models/product_data.dart';
import 'package:medical_store_app/components/models/product_model.dart';
import 'package:medical_store_app/components/products/product-grid.dart';
import 'package:medical_store_app/screens/add_to_cart_screen/add_to_cart.dart';
import 'package:medical_store_app/screens/notifcations_screen/notification.dart';
import 'package:medical_store_app/screens/shopping_Screen/shopping.dart';
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class HomeScreen extends StatefulWidget {
  final ProductModel? newProduct;
  final List<ProductModel>? addedProducts;
  const HomeScreen({super.key, this.newProduct, this.addedProducts});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProductModel> cartItems = [];
  List<ProductModel> addedProducts = [];

  @override
  void initState() {
    super.initState();

    if (widget.newProduct != null) {
      addedProducts.add(widget.newProduct!);
    }
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.newProduct != null &&
        !addedProducts.contains(widget.newProduct)) {
      setState(() {
        addedProducts.add(widget.newProduct!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // FINAL PRODUCT LIST (Default + Added)
    final List<ProductModel> combinedProducts = [
      ...productList,
      ...addedProducts,
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(250, 255, 255, 255),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 213,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                    color: ColorContraints.homeBanner,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 42,
                      left: 27,
                      right: 27,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 43,
                              height: 42,
                              child: CircleAvatar(
                                backgroundImage: AssetImage(
                                  "assets/images/user.jpg",
                                ),
                              ),
                            ),
                            Spacer(),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Notifications(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.notifications_none_sharp,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                IconButton(
                                  icon: Icon(
                                    Icons.shopping_bag_outlined,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            AddToCart(cartItems: cartItems),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "Hi Maria !",
                              style: TextStyle(
                                fontSize: FontContraints.headingSize,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              "Welcome to Quick Medical Store",
                              style: TextStyle(
                                fontSize: FontContraints.textSize,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                /// SEARCH BAR
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -25,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search Medicine & Healthcare products",
                          hintStyle: TextStyle(fontSize: 13),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            ////// MAIN CONTENT //////
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  SizedBox(height: 50),

                  Row(
                    children: [
                      Text(
                        "Top Category",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: FontContraints.textSize,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Category(
                        categoryText: "Dental",
                        bgColor: ColorContraints.dentalColor,
                      ),
                      Category(
                        categoryText: "Wellness",
                        bgColor: ColorContraints.WellnessColor,
                      ),
                      Category(
                        categoryText: "Homeo",
                        bgColor: ColorContraints.HomeoColor,
                      ),
                      Category(
                        categoryText: "Eye Care",
                        bgColor: ColorContraints.EyeCareColor,
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  /// Deals Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Deals of the Day",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: FontContraints.textSize,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => Shopping()),
                          );
                        },
                        child: Text(
                          "More",
                          style: TextStyle(
                            fontSize: 14,
                            color: ColorContraints.textHeadingColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  /// 🔥 FINAL PRODUCT GRID (NO DUPLICATE)
                  Wrap(
                    spacing: 15,
                    runSpacing: 35,
                    children: combinedProducts.map((product) {
                      return ProductGrid(
                        product: product,
                        cartItems: cartItems,
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
