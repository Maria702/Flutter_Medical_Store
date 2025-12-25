import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'package:medical_store_app/components/models/product_model.dart';
import 'package:medical_store_app/screens/Home_screen/home_screen.dart';
import 'package:medical_store_app/screens/add_product/add_product.dart';
import 'package:medical_store_app/screens/notifcations_screen/notification.dart';
import 'package:medical_store_app/screens/profile/profile_screen.dart';
import 'package:medical_store_app/screens/shopping_Screen/shopping.dart';

class BottomNavigationScreen extends StatefulWidget {
  final ProductModel? newProduct;

  const BottomNavigationScreen({super.key, required this.newProduct});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int selectedIndex = 0;

  late List<Widget> screens;

  @override
  void initState() {
    super.initState();

    screens = [
      HomeScreen(newProduct: widget.newProduct),
      Notifications(),
      AddProduct(),
      Shopping(),
      ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: screens[selectedIndex],
      ),

      bottomNavigationBar: CurvedNavigationBar(
        index: selectedIndex,
        backgroundColor: Colors.transparent,
        color: Colors.blueAccent,
        buttonBackgroundColor: Colors.blueAccent,
        height: 60,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 300),

        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.notifications, size: 30, color: Colors.white),
          Icon(Icons.add_box, size: 30, color: Colors.white),
          Icon(Icons.shopping_bag, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
