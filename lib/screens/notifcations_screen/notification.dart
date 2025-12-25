import 'package:flutter/material.dart';
import 'package:medical_store_app/components/bottom_navigation/bottom_navigation.dart';
import 'package:medical_store_app/components/notifications_list/notifications_list.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Notifications"),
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
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              NotificationsList(
                bgColor: Colors.pink.shade200,
                notificationTitle: "Gifts Offer",
                notificationText: "Deal buy one get one free",
                notificationTime: "Now",
              ),

              SizedBox(height: 20),
              NotificationsList(
                bgColor: Colors.blue.shade200,
                notificationTitle: "Coupon Offer",
                notificationText: "Deal buy one get one free",
                notificationTime: "15 minutes ago",
              ),
              SizedBox(height: 20),
              NotificationsList(
                bgColor: Colors.green.shade200,
                notificationTitle: "Congratulations",
                notificationText: "Deal buy one get one free",
                notificationTime: "15 minutes ago",
              ),
              SizedBox(height: 20),
              NotificationsList(
                bgColor: Colors.purpleAccent.shade200,
                notificationTitle: "Your Order Cancelled",
                notificationText: "Deal buy one get one free",
                notificationTime: "15 minutes ago",
              ),
              SizedBox(height: 20),
              NotificationsList(
                bgColor: Colors.red.shade200,
                notificationTitle: "Great Summer Offer",
                notificationText: "Deal buy one get one free",
                notificationTime: "15 minutes ago",
              ),
              SizedBox(height: 20),
              NotificationsList(
                bgColor: Colors.orange.shade200,
                notificationTitle: "20% on every sale",
                notificationText: "Deal buy one get one free",
                notificationTime: "15 minutes ago",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
