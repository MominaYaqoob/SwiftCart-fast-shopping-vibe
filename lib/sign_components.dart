import 'package:ecommerce_app/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignComponents extends StatelessWidget {
  final String toptext;
  const SignComponents({super.key, required this.toptext});

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
      child: Text(
        toptext,
        style: GoogleFonts.montserrat(
          textStyle:  TextStyle(
            color: Color(0xFF000000),
            fontWeight: FontWeight.w700,
            fontSize:screenHeight*0.036,
          ),
        ),
      ),
    );
  }
}

class textfield1 extends StatelessWidget {
  final String hinttext;
  final Icon preicon;
   textfield1({super.key, required this.hinttext, required this.preicon});


  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

   @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
      child: TextFormField(
        controller: emailController,
        decoration: InputDecoration(
          prefixIcon: preicon,
          fillColor: Color(0xFFDFDCDC),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xFFA8A8A9)),
          ),
          hintText: hinttext,
          hintStyle: TextStyle(
            fontSize: screenHeight*0.012,
            fontWeight: FontWeight.w500,
            color: Color(0xFF676767),
          ),
        ),
        validator: (value){
          if(value!.isEmpty){
            return 'enter email';
          }
          return null;
        },
      ),
    );
  }
}

class textfield extends StatelessWidget {
  final String hinttext;
  final Icon preicon;
  final Icon suficon;
  textfield({
    super.key,
    required this.hinttext,
    required this.preicon,
    required this.suficon,
  });

  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  @override

  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
      child: TextFormField(
        controller: passwordController,
        obscureText: true,
        decoration: InputDecoration(
          prefixIcon: preicon,
          fillColor: Color(0xFFDFDCDC),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Color(0xFFA8A8A9)),
          ),
          suffixIcon: suficon,
          hintText: hinttext,
          hintStyle: TextStyle(
            fontSize: screenHeight*0.012,
            fontWeight: FontWeight.w500,
            color: Color(0xFF676767),
          ),
        ),
        validator: (value){
          if(value!.isEmpty){
            return 'enter password';
          }
          return null;
        },
      ),
    );
  }
}

class Button extends StatelessWidget {
  final String text;
  final bool loading;
  const Button({super.key, required this.text, this.loading=false});

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Center(
      child: Container(
        height: screenHeight*0.06,
        width: screenWidth*0.88,
        decoration: BoxDecoration(color: Color(0xFFF83758),borderRadius: BorderRadius.circular(7)),
        child: Center(
          child: Center(child: loading?CircularProgressIndicator(color: Colors.white):Text(
            text,
            style: GoogleFonts.montserrat(
              textStyle:  TextStyle(
                color: Color(0xFFFFFFFF),
                fontWeight: FontWeight.w600,
                fontSize:screenHeight*0.020,
              ),
            ),
          ),
        ),
      ),),
    );
  }
}

class iconcontainer extends StatelessWidget {
  final String text;
  final String text2;
  final VoidCallback onpress;
  const iconcontainer({super.key, required this.text, required this.text2, required this.onpress});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: 140,
          width: 220,
          child: Column(
            children: [
              Center(
                child: Text(
                  '- OR Continue with -',
                  style: GoogleFonts.montserrat(
                    textStyle: const TextStyle(
                      color: Color(0xFF575757),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: Color(0xFFF6D3E0),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Color(0xFFF83758), width: 1.7),
                    ),
                    child: Image(image: AssetImage('assets/google.png')),
                  ),
                  SizedBox(width: 7),
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: Color(0xFFF6D3E0),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Color(0xFFF83758), width: 1.7),
                    ),
                    child: Image(image: AssetImage('assets/iphone.png')),
                  ),
                  SizedBox(width: 7),
                  Container(
                    height: 54,
                    width: 54,
                    decoration: BoxDecoration(
                      color: Color(0xFFF6D3E0),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Color(0xFFF83758), width: 1.7),
                    ),
                    child: Image(image: AssetImage('assets/facebook.png')),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    text,
                    style: GoogleFonts.montserrat(
                      textStyle: const TextStyle(
                        color: Color(0xFF575757),
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: onpress,
                    child: Text(
                      text2,
                      style: GoogleFonts.montserrat(
                        textStyle: const TextStyle(
                          color: Color(0xFFF83758),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                          decorationColor:Color(0xFFF83758),
                        ),
                      ),
                    ),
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
