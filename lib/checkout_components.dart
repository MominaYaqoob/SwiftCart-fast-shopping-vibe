import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutComponents extends StatelessWidget {
  final String image;
  final String text;
  final double width;
  final double heigh;
  final bool isSelected;
  final VoidCallback onTap;
  const CheckoutComponents({
    super.key,
    required this.image,
    required this.text,
    required this.width,
    required this.heigh,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    final Color borderColor = isSelected ? Color(0xFFF83758) : Colors.transparent;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 59,
        width: 500,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Color(0x6FF8F8F8),
          border: Border.all(
            color: borderColor,
            width: 2,
          ),

        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Row(
            children: [
              Image(width:width,height:heigh,image: AssetImage(image,)),
              Spacer(),
              Text(
                text,
                style: GoogleFonts.montserrat(
                  textStyle:  TextStyle(
                    color: Color(0xFF6E7179),
                    fontWeight: FontWeight.w500,
                    fontSize: screenHeight*0.015,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
