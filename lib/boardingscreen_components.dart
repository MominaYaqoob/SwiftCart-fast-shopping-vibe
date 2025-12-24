import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BoardingscreenComponents extends StatelessWidget {
  final String image;
  final String text;
  final String text1;
  const BoardingscreenComponents({
    super.key,
    required this.image,
    required this.text1,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage(image)),
            Text(
              text1,
              style: GoogleFonts.montserrat(
                textStyle:  TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w800,
                  fontSize: screenHeight*0.024,
                ),
              ),
            ),
            Text(
              text,
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFFA8A8A9),
                  fontWeight: FontWeight.w600,
                  fontSize: screenHeight*0.014,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
