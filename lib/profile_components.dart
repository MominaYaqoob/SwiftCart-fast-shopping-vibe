import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileComponents extends StatelessWidget {
  final String hinttext;
  final double fontsize;
  final String lable;
  const ProfileComponents({
    super.key,
    required this.hinttext,
    required this.fontsize,
    required this.lable,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              lable,
              style: GoogleFonts.montserrat(
                textStyle: const TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                fillColor: Color(0xFFFFFFFF),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Color(0xFFC8C8C8)),
                ),
                hintText: hinttext,
                hintStyle: TextStyle(
                  fontSize: fontsize,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF000000),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
