import 'package:ecommerce_app/forgetpassword.dart';
import 'package:ecommerce_app/profile_components.dart';
import 'package:ecommerce_app/sign_components.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'checkout.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Center(
          child: Text(
            'Checkout',
            style: GoogleFonts.montserrat(
              textStyle:  TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w600,
                fontSize: screenHeight*0.018,
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          Center(
            child: Stack(
              children: [
                Container(
                  height:screenHeight*0.098,
                  width: screenWidth*0.234,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),

                  ),
                  child: CircleAvatar(backgroundImage:AssetImage('assets/10.jpg'),

                    ),

                ),
                Positioned(
                  right: 0,
                  bottom: 2,
                  child: Container(
                    height: screenHeight*0.030,
                    width: screenWidth*0.07,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white,width: screenWidth*0.004),
                    ),
                    child: Icon(CupertinoIcons.pencil, weight: screenWidth*0.011,color: Colors.white,),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: screenHeight*0.03),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.05),
            child: Text(
              'Personal Details',
              style: GoogleFonts.montserrat(
                textStyle:  TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w600,
                  fontSize: screenHeight*0.02,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: 'aashifa@gmail.com',
            fontsize:screenHeight*0.013,
            lable: 'Email Address',
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: '***********',
            fontsize:screenHeight*0.012,
            lable: 'Password',
          ),
          SizedBox(height: screenHeight*0.03),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.05),
            child: Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Forgetpassword()));
                },
                child: Text(
                  'Change Password',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFF83758),
                      fontWeight: FontWeight.w500,
                      fontSize:screenHeight*0.012,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFFF83758),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.05),
            child: Text(
              'Business Address Details',
              style: GoogleFonts.montserrat(
                textStyle:  TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w600,
                  fontSize: screenHeight*0.018,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(hinttext: '450116', fontsize: screenHeight*0.014, lable: 'Pincode'),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: '216 St Pauls Rd, ',
            fontsize: screenHeight*0.016,
            lable: 'Address',
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(hinttext: 'London, ', fontsize: screenHeight*0.016, lable: 'City'),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: 'N1 2LL,, ',
            fontsize:  screenHeight*0.014,
            lable: 'State',
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: 'United Kingdom ',
            fontsize: screenHeight*0.014,
            lable: 'Country',
          ),
          SizedBox(height: screenHeight*0.03),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.02),
            child: Text(
              'Bank Account Details',
              style: GoogleFonts.montserrat(
                textStyle:  TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w600,
                  fontSize: screenHeight*0.018,
                ),
              ),
            ),
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: '204356XXXXXXX',
            fontsize:  screenHeight*0.014,
            lable: 'Bank Account Number',
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: 'Abhiraj Sisodiya ',
            fontsize:  screenHeight*0.014,
            lable: 'Account Holder’s Name',
          ),
          SizedBox(height: screenHeight*0.03),

          ProfileComponents(
            hinttext: 'SBIN00428 ',
            fontsize:  screenHeight*0.014,
            lable: 'IFSC Code',
          ),
          SizedBox(height: screenHeight*0.03),
          InkWell(onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Checkout()));},
              child: Button(text: 'Save')),
        ],
      ),
    );
  }
}
