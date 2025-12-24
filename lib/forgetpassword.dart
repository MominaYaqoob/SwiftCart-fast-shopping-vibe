import 'package:ecommerce_app/sign_components.dart';
import 'package:ecommerce_app/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SignComponents(toptext: 'Forgot\npassword?',),
          SizedBox(height: screenHeight*0.04),
          textfield1(
            hinttext: 'Enter your email address',
            preicon: Icon(Icons.email),
          ),

          SizedBox(height: screenHeight*0.040),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth*0.07),
            child: Row(
              children: [
                Text(
                  '* ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFFF4B26),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight*0.012,
                    ),
                  ),
                ),
                Text(
                  'We will send you a message to set or reset ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF575757),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight*0.012,
                    ),
                  ),
                ),

              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth*0.07),
            child: Text(
              'your new password' ,
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF575757),
                  fontWeight: FontWeight.w400,
                  fontSize: screenHeight*0.012,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight*0.04),
          InkWell(onTap: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignIn()),
            );
          },
              child: Button(text: 'Submit')),
        ],
      ),
    );
  }
}
