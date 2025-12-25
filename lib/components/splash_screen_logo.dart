import 'package:flutter/material.dart';

class SplashScreenLogo extends StatelessWidget {
  const SplashScreenLogo({super.key, required this.textColor});

  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.add, size: 45, color: Colors.blue),
          ),
          const SizedBox(height: 16),

          Text(
            'Quick Medical',
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w400,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
