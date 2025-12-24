import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShoppingpageComponents extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  const ShoppingpageComponents({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final Color containerColor = isSelected
        ? Color(0xFFFA7189)
        : Colors.transparent;
    final Color activeColor = Color(0xFFFA7189);
    final Color textColor = isSelected ? Colors.white : activeColor;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: screenHeight*0.032,
        width: screenWidth*0.15,
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Color(0xFFFA7189), width: 1.5),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: screenHeight * 0.016,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Containershop extends StatelessWidget {
  final String text;
  final IconData icon;
  const Containershop({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.028,
      width: screenWidth*0.235,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFF828282)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF828282)),
          SizedBox(width: screenWidth*0.005),
          Text(
            text,
            style: TextStyle(
              color: Color(0xFF828282),
              fontWeight: FontWeight.w500,
              fontSize: screenHeight * 0.010,
            ),
          ),
        ],
      ),
    );
  }
}

class shopcontainer extends StatelessWidget {
  final String text;
  final IconData icon;
  const shopcontainer({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight*0.060,
      width: screenWidth*0.38,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: screenWidth*0.05),
          Text(
            text,
            style: TextStyle(
              color: Color(0xFF000000),
              fontWeight: FontWeight.w500,
              fontSize: screenHeight * 0.014,
            ),
          ),
        ],
      ),
    );
  }
}
