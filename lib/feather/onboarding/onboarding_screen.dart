import 'package:flutter/material.dart';
import 'package:gradution_project/core/style_color/style_color.dart';
import 'package:gradution_project/feather/auth/login/login.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              /// IMAGE
              Expanded(
                flex: 5,
                child: Image.asset('assets/6.png', fit: BoxFit.contain),
              ),

              /// TEXT
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Fall in Love with\nCoffee in Blissful Delight!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: size.width * 0.07, // 👈 صغرناها
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Welcome to our cozy coffee corner,\n'
                      'where every cup is a delight for you.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: size.width * 0.04,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              /// BUTTON
              Padding(
                padding: EdgeInsets.only(bottom: size.height * 0.03),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttoncolor,
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.025,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(size.width * 0.04),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
