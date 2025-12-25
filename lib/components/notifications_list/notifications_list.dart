import 'package:flutter/material.dart';

class NotificationsList extends StatelessWidget {
  const NotificationsList({
    super.key,
    required this.notificationTitle,
    required this.notificationText,
    required this.notificationTime,
    required this.bgColor,
  });
  final String notificationTitle;
  final String notificationText;
  final String notificationTime;
  final Color bgColor;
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
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: CircleAvatar(
              radius: 30,

              backgroundColor: bgColor,
              child: Icon(Icons.card_giftcard, color: Colors.white),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  notificationTitle,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  notificationText,
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                SizedBox(height: 4),
                Text(
                  notificationTime,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
