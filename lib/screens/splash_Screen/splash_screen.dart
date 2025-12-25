import 'package:flutter/material.dart';
import 'package:medical_store_app/components/splash_screen_logo.dart';
import 'package:medical_store_app/screens/splash_Screen/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/logo_background.png', fit: BoxFit.cover),

          Container(
            color: const Color.fromARGB(255, 6, 90, 159).withOpacity(0.6),
          ),

          // --- Center Content ---
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [SplashScreenLogo(textColor: Colors.white)],
            ),
          ),
        ],
      ),
    );
  }
}
