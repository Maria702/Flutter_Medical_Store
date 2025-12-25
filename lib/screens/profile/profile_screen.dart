import 'package:flutter/material.dart';
import 'package:medical_store_app/components/bottom_navigation/bottom_navigation.dart';
import 'package:medical_store_app/components/profile_list/profile_list.dart';
import 'package:medical_store_app/screens/address/address.dart';
import 'package:medical_store_app/utilis/color_contraints.dart';
import 'package:medical_store_app/utilis/font_contraints.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: ColorContraints.primaryColor,
        title: Text("Profile"),
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => BottomNavigationScreen(newProduct: null),
              ),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 150,
                decoration: BoxDecoration(
                  color: ColorContraints.primaryColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 40),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage("assets/images/user.jpg"),
                      ),
                      SizedBox(width: 20),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Maria",
                            style: TextStyle(
                              fontSize: FontContraints.headingSize,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "ID : 129480",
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

              Positioned(
                right: 0,
                left: 0,
                top: 130,
                child: Center(
                  child: Container(
                    width: 350,
                    height: 105,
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
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.local_shipping_outlined, size: 38),
                            Text(
                              "All Orders",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.card_giftcard, size: 38),
                            Text(
                              "Voucher",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 80,
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MapSelectionScreen(),
                                    ),
                                  );
                                },
                                child: SizedBox(
                                  width: 80, // Give it width
                                  child: Column(
                                    children: [
                                      Icon(Icons.home_outlined, size: 38),
                                      Text(
                                        "Address",
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 110),
          Container(
            width: 350,
            height: 330,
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
            child: Column(
              children: [
                SizedBox(height: 15),
                ProfileList(
                  profileIcon: Icons.person_outline,
                  profileText: "My Profile",
                ),
                SizedBox(height: 15),
                ProfileList(
                  profileIcon: Icons.settings,
                  profileText: "Setting",
                ),
                SizedBox(height: 15),
                ProfileList(profileIcon: Icons.payment, profileText: "Payment"),
                SizedBox(height: 15),
                ProfileList(
                  profileIcon: Icons.help_outline,
                  profileText: "Faq",
                ),
                SizedBox(height: 15),
                ProfileList(
                  profileIcon: Icons.logout_outlined,
                  profileText: "Log out",
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
