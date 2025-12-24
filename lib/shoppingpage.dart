import 'package:ecommerce_app/shoppingpage_components.dart';
import 'package:ecommerce_app/shoppingpagecontainer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'checkout_shopping.dart';
import 'homescreen_components.dart';

class Shoppingpage extends StatefulWidget {
  const Shoppingpage({super.key});

  @override
  State<Shoppingpage> createState() => _ShoppingpageState();
}

class _ShoppingpageState extends State<Shoppingpage> { int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;


    return Scaffold(
      appBar: AppBar(
        actions: [
          Spacer(),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.015),
            child: InkWell(onTap:(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutShopping()));
            },child: Icon(Icons.shopping_cart_outlined)),
          ),
        ],
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.040),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Shoppingpagecontainer(),
              SizedBox(height: screenHeight*0.02),
              Text(
                'Size: 7UK',
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w600,
                    fontSize: screenHeight * 0.014,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.02),

      Row(
      children: [
      ShoppingpageComponents(
        text: '6 UK',
        isSelected: _selectedIndex == 0,
        onTap: () {
          setState(() {
            _selectedIndex = 0;
          });
        },
      ),
      SizedBox(width: screenWidth*0.030),
      ShoppingpageComponents(
        text: '7 UK',
        isSelected: _selectedIndex == 1, // Check if index 1 is selected
        onTap: () {
          setState(() {
            _selectedIndex = 1; // Select index 1
          });
        },
      ),
        SizedBox(width: screenWidth*0.030),
      ShoppingpageComponents(
        text: '8 UK',
        isSelected: _selectedIndex == 2,
        onTap: () {
          setState(() {
            _selectedIndex = 2;
          });
        },
      ),
        SizedBox(width: screenWidth*0.030),
      ShoppingpageComponents(
        text: '9 UK',
        isSelected: _selectedIndex == 3,
        onTap: () {
          setState(() {
            _selectedIndex = 3;
          });
        },
      ),
        SizedBox(width: screenWidth*0.030),
      ShoppingpageComponents(
        text: '10 UK',
        isSelected: _selectedIndex == 4,
        onTap: () {
          setState(() {
            _selectedIndex = 4;
          });
        },
      ),
      ],
    ),

// ...

    SizedBox(height: screenHeight*0.020),
              Text(
                'NIke Sneakers',
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w600,
                    fontSize: screenHeight * 0.020,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.010),
              Text(
                'Vision Alta Men’s Shoes Size (All Colours)',
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w400,
                    fontSize: screenHeight * 0.014,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Icon(Icons.star, color: Color(0xFFEDB310)),
                  Icon(Icons.star, color: Color(0xFFEDB310)),
                  Icon(Icons.star, color: Color(0xFFEDB310)),
                  Icon(Icons.star, color: Color(0xFFEDB310)),
                  Icon(Icons.star_half, color: Color(0xFFBBBBBB)),
                  SizedBox(width: screenWidth*0.010),
                  Text(
                    '56,890',
                    style: GoogleFonts.montserrat(
                      textStyle: TextStyle(
                        color: Color(0xFFBBBBBB),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.014,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight*0.015),
              Row(
                children: [
                  Text(
                    '₹2,999',
                    style: GoogleFonts.montserrat(
                      textStyle: TextStyle(
                        color: Color(0xFFBBBBBB),
                        fontWeight: FontWeight.w400,
                        fontSize: screenHeight * 0.014,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Color(0xFFBBBBBB),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth*0.020),
                  Text(
                    '₹1,500',
                    style: GoogleFonts.montserrat(
                      textStyle: TextStyle(
                        color: Color(0xFF000000),
                        fontWeight: FontWeight.w500,
                        fontSize: screenHeight * 0.014,
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth*0.020),
                  Text(
                    '50% Off',
                    style: GoogleFonts.montserrat(
                      textStyle: TextStyle(
                        color: Color(0xFFFE735C),
                        fontWeight: FontWeight.w600,
                        fontSize: screenHeight * 0.014,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight*0.015),
              Text(
                'Product Details',
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.014,
                  ),
                ),
              ),
              Text(
                'Perhaps the most iconic sneaker of all-time, this original \n"Chicago"? colorway is the cornerstone to any sneaker \ncollection. Made famous in 1985 by Michael Jordan, the \nshoe has stood the test of time, becoming the most \nfamous colorway of the Air Jordan 1. This 2015 release saw \nthe ...More',
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w400,
                    fontSize: screenHeight * 0.012,
                  ),
                ),
              ),
              SizedBox(height: screenHeight*0.015),
              Row(
                children: [
                  Containershop(
                    text: 'Nearest Store',
                    icon: Icons.location_on_outlined,
                  ),
                  SizedBox(width: screenWidth*0.020),
                  Container(
                    height: screenHeight*0.028,
                    width: screenWidth*0.2,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF828282)),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.lock_outline, color: Color(0xFF828282)),
                        SizedBox(width: screenWidth*0.04),
                        Text(
                          'VIP',
                          style: TextStyle(
                            color: Color(0xFF828282),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.010,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: screenWidth*0.02),
                  Containershop(
                    text: 'Return policy',
                    icon: Icons.policy_outlined,
                  ),
                ],
              ),
              SizedBox(height: screenHeight*0.015),
              Container(
                width: screenWidth*0.950,
                height: screenHeight*0.090,
                color: Color(0xFFFFCCD5),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth*0.060),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: screenHeight*0.015),
                      Text(
                        'Delivery in ',
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight * 0.014,
                        ),
                      ),
                      SizedBox(height: screenHeight*0.005),
                      Text(
                        '1 within Hour',
                        style: TextStyle(
                          color: Color(0xFF010101),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight * 0.021,
                        ),
                      ),],),),),
                      SizedBox(height: screenHeight*0.020),
                      Row(
                        children: [
                          shopcontainer(
                            text: 'View Similar',
                            icon: CupertinoIcons.eye,
                          ),
                          SizedBox(width: screenWidth*0.003),
                          shopcontainer(
                            text: 'Add to Compare',
                            icon: CupertinoIcons.rotate_left,
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight*0.020,),
                      Text('Similar To', style: TextStyle(
                        color: Color(0xFF010101),
                        fontWeight: FontWeight.w600,
                        fontSize: screenHeight * 0.020,
                      ),),
              SizedBox(height: screenHeight*0.020,),
                      Row(
                        children: [
                          Container2(
                            image: 'assets/33.png',
                            text: 'Women Printed Kurta',
                            text2: '₹1500',
                            text1: '₹2499',
                            text4: '40%Off',
                            text3: '56890',
                          ),
                          Container2(
                            image: 'assets/34.png',
                            text: 'HRX by Hrithik Roshan',
                            text2: '₹2499',
                            text1: '₹4999',
                            text4: '50%Off',
                            text3: '344567',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

    );
  }
}
