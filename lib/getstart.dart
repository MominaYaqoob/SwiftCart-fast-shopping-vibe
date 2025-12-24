import 'package:ecommerce_app/home_screen.dart';
import 'package:ecommerce_app/homepage.dart';
import 'package:ecommerce_app/profile.dart';
import 'package:ecommerce_app/sign_components.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Getstart extends StatefulWidget {
  const Getstart({super.key});

  @override
  State<Getstart> createState() => _GetstartState();
}

class _GetstartState extends State<Getstart> {
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Image(
            image: AssetImage('assets/4.jpg'),
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: screenHeight*0.400,
              width: screenWidth*4.15,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x18000000),
                  Color(0x3C000000),
                  Color(0xFF000000)
                ])
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('      You want\n Authentic, here\n       you go!', style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w600,
                    fontSize: screenHeight*0.034,
                      letterSpacing: 1,
                    ),
                    ),),
                    SizedBox(height: screenHeight*0.02,),
                    Text('  Find it here, buy it now!', style: GoogleFonts.montserrat(
                      textStyle:  TextStyle(
                        color: Color(0xFFF2F2F2),
                        fontWeight: FontWeight.w400,
                        fontSize: screenHeight*0.014,
                        letterSpacing: 1,
                      ),
                    ),),
                    SizedBox(height:screenHeight*0.040),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>HomeScreen()),
                          );
                        },
                        child: Container(
                          height: screenHeight*0.055,
                          width:screenWidth*0.6,
                          decoration: BoxDecoration(color: Color(0xFFF83758)),
                          child: Center(
                            child: Text(
                             'Get Started',
                              style: GoogleFonts.montserrat(
                                textStyle: TextStyle(
                                  color: Color(0xFFFFFFFF),
                                  fontWeight: FontWeight.w600,
                                  fontSize: screenHeight*0.02,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
        
      ),
      
    );
  }
}
