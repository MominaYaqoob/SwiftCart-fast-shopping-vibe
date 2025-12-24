import 'package:ecommerce_app/forgetpassword.dart';
import 'package:ecommerce_app/getstart.dart';
import 'package:ecommerce_app/sign_components.dart';
import 'package:ecommerce_app/signup.dart';
import 'package:ecommerce_app/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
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

  void login() {
    auth
        .signInWithEmailAndPassword(
          email: emailController.text.toString(),
          password: passwordController.text.toString(),

        )
        .then((value) {
      Utils().toastMessage(value.user!.email.toString());
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Getstart()));
    })
        .onError((error, strackTrace) {
          debugPrint(error.toString());
          Utils().toastMessage(error.toString());
        });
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
          SignComponents(toptext: 'Welcome\nBack!'),
          SizedBox(height: screenHeight * 0.055),
          Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.050,
                  ),
                  child: TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      fillColor: Color(0xFFDFDCDC),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Color(0xFFA8A8A9)),
                      ),
                      hintText: 'Username or Email',
                      hintStyle: TextStyle(
                        fontSize: screenHeight * 0.012,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF676767),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'enter email';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: screenHeight * 0.052),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.050,
                  ),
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
                      suffixIcon: Icon(CupertinoIcons.eye),
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        fontSize: screenHeight * 0.012,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF676767),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'enter password';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: screenHeight * 0.015),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.048,
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Forgetpassword(),
                          ),
                        );
                      },
                      child: Text(
                        'Forgot Password?',
                        style: GoogleFonts.montserrat(
                          textStyle: TextStyle(
                            color: const Color(0xFFF83758),
                            fontWeight: FontWeight.w400,
                            fontSize: screenHeight * 0.012,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.07),
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      login();
                    }
                    //
                  },
                  child: Button(text: 'Login'),
                ),

                SizedBox(height: screenHeight * 0.08),
                iconcontainer(
                  text: 'Create An Account',
                  text2: 'Sign Up',
                  onpress: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signup()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
