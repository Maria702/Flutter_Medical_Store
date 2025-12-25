import 'package:flutter/material.dart';

class ProfileList extends StatelessWidget {
  const ProfileList({
    super.key,
    required this.profileText,
    required this.profileIcon,
  });
  final String profileText;
  final IconData profileIcon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 10, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(profileIcon, size: 30, color: Colors.grey),

          SizedBox(width: 12),
          Text(profileText),
          Spacer(),

          Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
        ],
      ),
    );
  }
}
