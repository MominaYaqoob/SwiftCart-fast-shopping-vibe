import 'dart:ffi';

import 'package:ecommerce_app/sign_components.dart';
import 'package:ecommerce_app/sign_in.dart';
import 'package:ecommerce_app/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool loading=false;
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Form(
            key:_formKey,
            child: Column(
              children: [
                SignComponents(toptext: 'Create an\naccount'),
                SizedBox(height: screenHeight * 0.048),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
            child: TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                prefixIcon:Icon(Icons.person),
                fillColor: Color(0xFFDFDCDC),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xFFA8A8A9)),
                ),
                hintText:'Username or Email',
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
          ),
                SizedBox(height: screenHeight * 0.052),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
            child: TextFormField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                fillColor: Color(0xFFDFDCDC),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xFFA8A8A9)),
                ),
                suffixIcon:  Icon(CupertinoIcons.eye),
                hintText: 'Password',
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
            ),),
           SizedBox(height: screenHeight * 0.048),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth*0.050),
                  child: TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      fillColor: Color(0xFFDFDCDC),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Color(0xFFA8A8A9)),
                      ),
                      suffixIcon:  Icon(CupertinoIcons.eye),
                      hintText: 'Confirm Password',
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
                  ),),
              ],
            ),
          ),

          SizedBox(height: screenHeight * 0.04),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
            child: Row(
              children: [
                Text(
                  'By clicking the',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF575757),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),

                Text(
                  ' Register',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFFF4B26),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
                Text(
                  ' button, you agree',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF575757),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
            child: Text(
              'to the public offer',
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF575757),
                  fontWeight: FontWeight.w400,
                  fontSize: screenHeight * 0.012,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight * 0.05),
          InkWell(
        
            child: Button(text: 'Create Account'),
            onTap: () {
              if (_formKey.currentState!.validate()){
                setState(() {
                  loading=true;
                });
                auth.createUserWithEmailAndPassword(
                    email:emailController.text.toString(),
                    password:passwordController.text.toString()
                ).then((value){
                  Utils().toastMessage(value.user!.email.toString());
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>SignIn()));
                  setState(() {
                    loading=false;
                  });
                }).onError((error, stackTrace){
                  Utils().toastMessage(error.toString());
                  setState(() {
                    loading=false;
                  });
                });
              }
              //Navigator.push(context, MaterialPageRoute(builder: (context) => SignIn()),);
               },
          ),
          SizedBox(height: screenHeight * 0.04),
          iconcontainer(
            text: 'I Already Have an Account',
            text2: 'Login',
            onpress: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignIn()),
              );
            },
          ),
        ],
      ),
    );
  }
}
