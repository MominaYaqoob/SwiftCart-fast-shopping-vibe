
import 'package:ecommerce_app/splash_services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashServices splashScreen = SplashServices();
  @override
  void initState() {
    super.initState();
    splashScreen.isLogin(context);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(

      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(image: AssetImage('assets/splash.png')),
            Text(
              'Stylish',
              style: GoogleFonts.libreCaslonText(
                textStyle: TextStyle(
                  color: Color(0xFFF83758),
                  fontWeight: FontWeight.w700,
                  fontSize: screenHeight * 0.040,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

