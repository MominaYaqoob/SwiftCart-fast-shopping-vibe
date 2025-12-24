import 'package:ecommerce_app/checkout_shopping.dart';
import 'package:ecommerce_app/shoppingpage.dart';
import 'package:ecommerce_app/sign_components.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'checkout.dart';

class Placeorder extends StatefulWidget {
  const Placeorder({super.key});

  @override
  State<Placeorder> createState() => _PlaceorderState();
}

class _PlaceorderState extends State<Placeorder> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Shopping Bag')),
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutShopping()));
        }, icon: Icon(Icons.keyboard_arrow_left_sharp)),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Icon(CupertinoIcons.heart),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Container(
              height: 145,
              width: 426,
              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(blurRadius: 0.2, color: Color(0x5CFFFFFF)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,

                    children: [
                      Image(
                        image: AssetImage('assets/girl.jpg'),
                        height: 125,
                        width: 153,
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Women’s Casual Wear',
                            style: GoogleFonts.montserrat(
                              textStyle: TextStyle(
                                color: Color(0xFF000000),
                                fontWeight: FontWeight.w600,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),

                          Text(
                            'Checked Single-Breasted \nBlazer',
                            style: GoogleFonts.montserrat(
                              textStyle: TextStyle(
                                color: Color(0xFF000000),
                                fontWeight: FontWeight.w400,
                                fontSize: screenHeight * 0.013,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Container(
                                height: 25,
                                width: 86,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF2F2F2),
                                  border: Border.all(color: Color(0xFFCACACA)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Size  42',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.010,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Icon(Icons.keyboard_arrow_down),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10),
                              Container(
                                height: 25,
                                width: 86,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF2F2F2),
                                  border: Border.all(color: Color(0xFFCACACA)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Qty  1',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.010,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Icon(Icons.keyboard_arrow_down),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                'Delivery by ',
                                style: GoogleFonts.montserrat(
                                  textStyle: TextStyle(
                                    color: Color(0xFF000000),
                                    fontWeight: FontWeight.w400,
                                    fontSize: screenHeight * 0.013,
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                '10 May 2XXX',
                                style: GoogleFonts.montserrat(
                                  textStyle: TextStyle(
                                    color: Color(0xFF000000),
                                    fontWeight: FontWeight.w600,
                                    fontSize: screenHeight * 0.016,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
            Row(
              children: [
                Image(
                  image: AssetImage('assets/Vector.png'),
                  height: 20,
                  width: 31,
                ),
                SizedBox(width: 5),
                Text(
                  'Apply Coupons',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  'Select',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Divider(height: 2),
            SizedBox(height: 20),
            Text(
              'Order Payment Details',
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight * 0.017,
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'Order Amounts',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  '7,000.00 ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'Convenience',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'Know More',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  'Apply Coupon',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'Delivery Fee',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.014,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  'Free',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.014,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Divider(height: 3),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Order Total',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w500,
                      fontSize: screenHeight * 0.017,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  '7,000.00 ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'EMI  Available ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.016,
                    ),
                  ),
                ),

                SizedBox(width: 10),
                Text(
                  'Details',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Divider(height: 2),
            SizedBox(height: 40),
            Container(
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(
                        '7,000.00 ',
                        style: GoogleFonts.montserrat(
                          textStyle: TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w600,
                            fontSize: screenHeight * 0.016,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'View Details',
                        style: GoogleFonts.montserrat(
                          textStyle: TextStyle(
                            color: Color(0xFFF83758),
                            fontWeight: FontWeight.w600,
                            fontSize: screenHeight * 0.012,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>  Checkout()),
                      );
                    },
                    child: Container(
                      height: 48,
                      width: 219,
                      decoration: BoxDecoration(
                        color: Color(0xFFF83758),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Proceed to Payment',
                          style: GoogleFonts.montserrat(
                            textStyle: const TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.w600,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
