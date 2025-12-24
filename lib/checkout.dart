import 'package:ecommerce_app/sign_components.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'checkout_components.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {int _selectedIndex = 0;
@override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final Color activeColor = Color(0xFFF83758);
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Checkout',
            style: GoogleFonts.montserrat(
              textStyle:  TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w600,
                fontSize: screenHeight*0.022,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth*0.09),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height:screenHeight*0.02),
            Row(
              children: [
                Text(
                  'Order',
                  style: GoogleFonts.montserrat(
                    textStyle:  TextStyle(
                      color: Color(0xFFA8A8A9),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  '7,000',
                  style: GoogleFonts.montserrat(
                    textStyle:  TextStyle(
                      color: Color(0xFFA8A8A9),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height:screenHeight*0.02),
            Row(
              children: [
                Text(
                  'Shipping',
                  style: GoogleFonts.montserrat(
                    textStyle:  TextStyle(
                      color: Color(0xFFA8A8A9),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  '30',
                  style: GoogleFonts.montserrat(
                    textStyle:  TextStyle(
                      color: Color(0xFFA8A8A9),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height:screenHeight*0.02),
            Row(
              children: [
                Text(
                  'Total',
                  style: GoogleFonts.montserrat(
                    textStyle:  TextStyle(
                      color: Color(0xFF4C5059),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  '7,030',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF4C5059),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight*0.018,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height:screenHeight*0.015),
            Divider(),
            SizedBox(height:screenHeight*0.02),
            Text(
              'Payment',
              style: GoogleFonts.montserrat(
                textStyle:  TextStyle(
                  color: Color(0xFF222222),
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight*0.018,
                ),
              ),
            ),
            SizedBox(height:screenHeight*0.04),
            CheckoutComponents(
              image: 'assets/visa 1.png',
              text: '*********2109',
             width: 47, heigh: 20,
              isSelected: _selectedIndex == 0,
              onTap: () {
                setState(() {
                  _selectedIndex = 0;
                });
              },
            ),
            SizedBox(height:screenHeight*0.04),
            CheckoutComponents(
              image: 'assets/paypal 1.png',
              text: '*********2109',
             width: 62, heigh: 20,  isSelected: _selectedIndex == 1,
              onTap: () {
                setState(() {
                  _selectedIndex = 1;
                });
              },
            ),
            SizedBox(height:screenHeight*0.04),
            CheckoutComponents(
              image: 'assets/11.png',
              text: '*********2109',
             width: 20, heigh: 20,  isSelected: _selectedIndex == 2,
              onTap: () {
                setState(() {
                  _selectedIndex = 2;
                });
              },
            ),
            SizedBox(height:screenHeight*0.04),
            CheckoutComponents(
              image: 'assets/14.png',
              text: '*********2109',
             width: 25, heigh: 40.36,  isSelected: _selectedIndex == 3,
              onTap: () {
                setState(() {
                  _selectedIndex = 3;
                });
              },
            ),
            SizedBox(height:screenHeight*0.050),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Column(
                          children: [
                            SizedBox(height:screenHeight*0.06),
                            Center(child: Image(image: AssetImage('assets/Star 1.png'))),
                            SizedBox(height:screenHeight*0.03),
                            Text(
                              'Payment done successfully.',
                              style: GoogleFonts.montserrat(
                                textStyle:  TextStyle(
                                  color: Color(0xFF222222),
                                  fontWeight: FontWeight.w600,
                                  fontSize: screenHeight*0.014,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: Button(text: 'Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
