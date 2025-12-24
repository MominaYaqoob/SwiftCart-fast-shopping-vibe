import 'package:ecommerce_app/home_screen.dart';
import 'package:ecommerce_app/placeorder.dart';
import 'package:ecommerce_app/shoppingpage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutShopping extends StatefulWidget {
  const CheckoutShopping({super.key});

  @override
  State<CheckoutShopping> createState() => _CheckoutShoppingState();
}

class _CheckoutShoppingState extends State<CheckoutShopping> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
        }, icon: Icon(Icons.keyboard_arrow_left_sharp)),
        title: Center(
          child: Text(
            'Checkout',
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w600,
                fontSize: screenHeight * 0.018,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                Icon(Icons.location_on_outlined),
                SizedBox(width: 10),
                Text(
                  'Delivery Address',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.014,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Container(
                  height: 78,
                  width: 241,

                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(blurRadius: 0.2, color: Color(0x5CFFFFFF)),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth*0.015),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Spacer(),
                            Icon(Icons.edit_calendar_outlined, size: screenHeight*0.012),
                          ],
                        ),
                        Text(
                          'Address :',
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight * 0.012,
                            ),
                          ),
                        ),
                        Text(
                          '216 St Pauls Rd, London N1 2LL, UK\nContact :  +44-784232',
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.w400,
                              fontSize: screenHeight * 0.012,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: screenWidth*0.020),
                Container(
                  height: 78,
                  width: 78,
                  decoration: BoxDecoration(

                    boxShadow: [

                      BoxShadow(blurRadius: 0.2, color: Color(0x5CFFFFFF)),
                    ],
                  ),
                  child: Icon(Icons.add_circle_outline, size: 24),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Shopping List',
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w600,
                  fontSize: screenHeight * 0.014,
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 135,
              width: 340,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(blurRadius: 0.2, color: Color(0x5CFFFFFF)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image(
                        image: AssetImage('assets/girl.jpg'),
                        height: 125,
                        width: 135,
                      ),
                      SizedBox(width: 15),
                      InkWell(onTap:(){ Navigator.push(context, MaterialPageRoute(builder: (context)=>Placeorder()));},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Women’s Casual Wear'),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text('Variations : '),
                                SizedBox(width: 5,),
                                Container(
                                  height: 17,
                                  width: 39,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFF0E0808)),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'black',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.010,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5,),
                                Container(
                                  height: 17,
                                  width: 39,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFF0E0808)),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Red',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.010,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text('4.8'),
                                Icon(Icons.star, color: Color(0xFFEDB310)),
                                Icon(Icons.star, color: Color(0xFFEDB310)),
                                Icon(Icons.star, color: Color(0xFFEDB310)),
                                Icon(Icons.star, color: Color(0xFFEDB310)),
                                Icon(Icons.star_half, color: Color(0xFFBBBBBB)),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Container(
                                  height: 29,
                                  width: 84,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Color(0xFFCACACA)),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '34.00',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFF000000),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.010,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5,),
                                Container(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        'upto 33% off  ',
                                        style: GoogleFonts.montserrat(
                                          textStyle: TextStyle(
                                            color: Color(0xFFEB3030),
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenHeight * 0.008,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '64.00',
                                        style: GoogleFonts.montserrat(
                                          textStyle: TextStyle(
                                            color: Color(0xFFA7A7A7),
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenHeight * 0.008,
                                            decoration:
                                                TextDecoration.lineThrough,
                                            decorationColor: Color(0xFFBBBBBB),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey,height: 3,),
            SizedBox(height: 10,),
            Row(
              children: [
                Text('Total Order (1)   :', style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.012,

                  ),
                ),),
                Spacer(),
                Text('34.00', style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w600,
                    fontSize: screenHeight * 0.012,


                  ),
                ),)
              ],
            ),
            SizedBox(height: 40),
            Container(
              height: 135,
              width: 340,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(blurRadius: 0.2, color: Color(0x5CFFFFFF)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image(
                        image: AssetImage('assets/60.png'),
                        height: 125,
                        width: 135,
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Men’s Jacket'),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text('Variations : '),
                              SizedBox(width: 5,),
                              Container(
                                height: 17,
                                width: 39,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFF0E0808)),
                                ),
                                child: Center(
                                  child: Text(
                                    'Green',
                                    style: GoogleFonts.montserrat(
                                      textStyle: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontSize: screenHeight * 0.010,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5,),
                              Container(
                                height: 17,
                                width: 39,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFF0E0808)),
                                ),
                                child: Center(
                                  child: Text(
                                    'Grey',
                                    style: GoogleFonts.montserrat(
                                      textStyle: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontSize: screenHeight * 0.010,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Text('4.7'),
                              Icon(Icons.star, color: Color(0xFFEDB310)),
                              Icon(Icons.star, color: Color(0xFFEDB310)),
                              Icon(Icons.star, color: Color(0xFFEDB310)),
                              Icon(Icons.star, color: Color(0xFFEDB310)),
                              Icon(Icons.star_half, color: Color(0xFFBBBBBB)),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Container(
                                height: 29,
                                width: 84,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFFCACACA)),
                                ),
                                child: Center(
                                  child: Text(
                                    '45.00',
                                    style: GoogleFonts.montserrat(
                                      textStyle: TextStyle(
                                        color: Color(0xFF000000),
                                        fontWeight: FontWeight.w500,
                                        fontSize: screenHeight * 0.010,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 5,),
                              Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      'upto 28% off  ',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFFEB3030),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.008,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '67.00',
                                      style: GoogleFonts.montserrat(
                                        textStyle: TextStyle(
                                          color: Color(0xFFA7A7A7),
                                          fontWeight: FontWeight.w500,
                                          fontSize: screenHeight * 0.008,
                                          decoration:
                                          TextDecoration.lineThrough,
                                          decorationColor: Color(0xFFBBBBBB),
                                        ),
                                      ),
                                    ),
                                  ],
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
            Divider(color: Colors.grey,height: 2,),
            SizedBox(height: 10,),
            Row(
              children: [
                Text('Total Order (1)   :', style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight * 0.012,

                  ),
                ),),
                Spacer(),
                Text('45.00', style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFF000000),
                    fontWeight: FontWeight.w600,
                    fontSize: screenHeight * 0.012,


                  ),
                ),)
              ],
            )
          ],
        ),
      ),
    );
  }
}
