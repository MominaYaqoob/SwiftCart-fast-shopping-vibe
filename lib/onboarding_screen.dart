import 'dart:ffi';

import 'package:ecommerce_app/boardingscreen_components.dart';
import 'package:ecommerce_app/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  final Controller = PageController();
  bool isLastpage = false;
  void dispose() {
    Controller.dispose();
    super.dispose();
  }

  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.02),
            child: InkWell(
              onTap: () => Controller.jumpToPage(2),
              child: Text(
                'Skip',
                style: GoogleFonts.montserrat(
                  textStyle: const TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: isLastpage
          ? TextButton(
              onPressed: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignIn()),
                );
              },
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => Controller.previousPage(
                      duration: Duration(microseconds: 3),
                      curve: Curves.easeInOut,
                    ),
                    child: Text(
                      'Prev',
                      style: GoogleFonts.montserrat(
                        textStyle: TextStyle(
                          color: Color(0xFFC4C4C4),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight*0.018,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth*0.23),
                  SmoothPageIndicator(
                    controller: Controller,
                    count: 3,
                    effect: WormEffect(
                      dotColor: Colors.grey,
                      activeDotColor: Colors.black,
                    ),
                    onDotClicked: (index) {},
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>SignIn()));},
                    child: Text(
                      'Get Started',
                      style: GoogleFonts.montserrat(
                        textStyle: TextStyle(
                          color: Color(0xFFF83758),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight*0.018,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
            padding:  EdgeInsets.all(screenHeight*0.009),
            child: Container(
              height: 50,
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => Controller.previousPage(
                      duration: Duration(microseconds: 3),
                      curve: Curves.easeInOut,
                    ),
                    child: Text(
                      'Prev',
                      style: GoogleFonts.montserrat(
                        textStyle: TextStyle(
                          color: Color(0xFFC4C4C4),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight*0.018,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth*0.23),
                  SmoothPageIndicator(
                    controller: Controller,
                    count: 3,
                    effect: WormEffect(
                      dotColor: Colors.grey,
                      activeDotColor: Colors.black,
                    ),
                    onDotClicked: (index) => Controller.animateToPage(
                      index,
                      duration: Duration(microseconds: 3),
                      curve: Curves.easeInOut,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () => Controller.nextPage(
                      duration: Duration(microseconds: 3),
                      curve: Curves.easeInOut,
                    ),

                    child: Text(
                      'Next',
                      style: GoogleFonts.montserrat(
                        textStyle:  TextStyle(
                          color: Color(0xFFF83758),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight*0.018,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      body: PageView(
        controller: Controller,
        onPageChanged: (index) {
          setState(() => isLastpage = index == 2);
        },
        children: [
          BoardingscreenComponents(
            image: 'assets/1.png',
            text1: 'Choose Products',
            text:
                'Amet minim mollit non deserunt ullamco est\n    sit aliqua dolor do amet sint. Velit officia\n          consequat duis enim velit mollit.',
          ),
          BoardingscreenComponents(
            image: 'assets/2.png',
            text1: 'Make Payment',
            text:
                'Amet minim mollit non deserunt ullamco est\n     sit aliqua dolor do amet sint. Velit officia\n          consequat duis enim velit mollit.',
          ),
          BoardingscreenComponents(
            image: 'assets/3.png',
            text1: 'Get Your Order',
            text:
                'Amet minim mollit non deserunt ullamco est\n     sit aliqua dolor do amet sint. Velit officia\n          consequat duis enim velit mollit.',
          ),
        ],
      ),
    );
  }
}
