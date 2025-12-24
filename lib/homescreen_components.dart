
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Searchbar extends StatelessWidget {
  const Searchbar({super.key});

  @override
  Widget build(BuildContext context) {
 double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return TextFormField(
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        prefixIcon: Icon(Icons.search, color: Color(0xFFBBBBBB)),
        suffixIcon: Icon(Icons.mic, color: Color(0xFFBBBBBB)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        fillColor: Color(0xFFF0F0F0),
        filled: true,
        hintText: 'Search any Product..',
        hintStyle: GoogleFonts.montserrat(
          textStyle: TextStyle(
            color: Color(0xFFBBBBBB),
            fontWeight: FontWeight.w400,
            fontSize: screenHeight * 0.014,
          ),
        ),
      ),
    );
  }
}


class Listimages extends StatelessWidget {
  final String image;
  final String text;
  const Listimages({super.key, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          child: CircleAvatar(
            radius: 31,
            backgroundImage: AssetImage(image,),),
        ),
        SizedBox(height: 15),
        Text(
          text,
          style: GoogleFonts.montserrat(
            textStyle: TextStyle(
              color: Color(0xFF21003D),
              fontWeight: FontWeight.w400,
              fontSize: screenHeight * 0.010,
            ),
          ),
        ),
      ],
    );
  }
}


class Homeonboarding extends StatelessWidget {
  final String image;
  const Homeonboarding({super.key, required this.image});

  @override

  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: 189,
      width: 420,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),child:  Image(
                image: AssetImage(image),
                height: 189,
                width: 420,
                fit: BoxFit.cover,

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30.0),
              child: Container(
                height: 189,
                width: 400,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '50-40% OFF',
                        style:

                        TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w700,
                          fontSize: screenHeight * 0.020,
                        ),

                      ),
                      SizedBox(height: 5),
                      Text(
                        'Now in (product)',
                        style:

                        TextStyle(
                          color: Color(0xFFF2F2F2),
                          fontWeight: FontWeight.w400,
                          fontSize: screenHeight * 0.012,
                        ),

                      ),
                      SizedBox(height: 5),
                      Text(
                        'All colours',
                        style:

                        TextStyle(
                          color: Color(0xFFF2F2F2),
                          fontWeight: FontWeight.w400,
                          fontSize: screenHeight * 0.012,
                        ),

                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 50,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Center(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Shop Now',
                                style:

                                TextStyle(
                                  color: Color(0xFFFFFFFF),
                                  fontWeight: FontWeight.w600,
                                  fontSize: screenHeight * 0.02,
                                ),

                              ),
                              Icon(Icons.arrow_forward, color: Colors.white),
                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class Container2 extends StatelessWidget {
  final String image;
  final String text;
  final String text1;
  final String text2;
  final String text3;
  final String text4;
  const Container2({
    super.key,
    required this.image,
    required this.text,
    required this.text2,
    required this.text1,
    required this.text4,
    required this.text3,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: 241,
      width: 170,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image(image: AssetImage(image), width: 170),
          Text(
            text,
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w500,
                fontSize: screenHeight * 0.012,
              ),
            ),
          ),
          Text(
            'Neque porro quisquam est qui \ndolorem ipsum quia',
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w400,
                fontSize: screenHeight * 0.010,
              ),
            ),
          ),
          Text(
            text1,
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w500,
                fontSize: screenHeight * 0.012,
              ),
            ),
          ),
          Row(
            children: [
              Text(
                text2,
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFFBBBBBB),
                    fontWeight: FontWeight.w300,
                    fontSize: screenHeight * 0.012,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Color(0xFFBBBBBB)
                  ),
                ),
              ),
              SizedBox(width: 20),
              Text(
                text3,
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFFFE735C),
                    fontWeight: FontWeight.w300,
                    fontSize: screenHeight * 0.012,
                  ),
                ),
              ),
            ],
          ),

          Row(
            children: [
              Icon(Icons.star, color: Color(0xFFEDB310)),
              Icon(Icons.star, color: Color(0xFFEDB310)),
              Icon(Icons.star, color: Color(0xFFEDB310)),
              Icon(Icons.star, color: Color(0xFFEDB310)),
              Icon(Icons.star_half, color: Color(0xFFBBBBBB)),
              Text(
                text4,
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFFBBBBBB),
                    fontWeight: FontWeight.w300,
                    fontSize: screenHeight * 0.010,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Container3 extends StatelessWidget {
  final String text;
  final String text2;
  final IconData icon;
  final bcolor;
  const Container3({
    super.key,
    required this.icon,
    required this.text,
    required this.text2,
    required this.bcolor,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: 80,
      width: 500,
      decoration: BoxDecoration(
        color: bcolor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: GoogleFonts.montserrat(
                        textStyle: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w600,
                          fontSize: screenHeight * 0.016,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(icon, color: Colors.white),
                        Text(
                          text2,
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.w600,
                              fontSize: screenHeight * 0.012,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                Spacer(),

                Container(
                  height: 28,
                  width: 89,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Center(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'View all',
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.w600,
                              fontSize: screenHeight * 0.012,
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Container4 extends StatelessWidget {
  final String image;
  final String text;
  final String text1;
  final String text2;
  final String text3;

  const Container4({
    super.key,
    required this.image,
    required this.text,
    required this.text2,
    required this.text1,

    required this.text3,
  });
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: 200,
      width: 146,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image(image: AssetImage(image), height: 100,width: 146,),
          Text(
            text,
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w400,
                fontSize: screenHeight * 0.012,
              ),
            ),
          ),
          Text(
            text1,
            style: GoogleFonts.montserrat(
              textStyle: TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.w500,
                fontSize: screenHeight * 0.012,
              ),
            ),
          ),
          Row(
            children: [
              Text(
                text2,
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFFBBBBBB),
                    fontWeight: FontWeight.w300,
                    fontSize: screenHeight * 0.012,
                  ),
                ),
              ),
              SizedBox(width: 20),
              Text(
                text3,
                style: GoogleFonts.montserrat(
                  textStyle: TextStyle(
                    color: Color(0xFFFE735C),
                    fontWeight: FontWeight.w300,
                    fontSize: screenHeight * 0.012,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Container5 extends StatelessWidget {
  final String image;
  final String text;
  final String text1;
  final String text2;
  final String text3;

  const Container5({
    super.key,
    required this.image,
    required this.text,
    required this.text2,
    required this.text1,

    required this.text3,
  });
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: 350,
decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(10),
  color: Colors.white70
),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [AspectRatio(
        aspectRatio: 2.2 / 1.2,
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
          child: Image(image: AssetImage(image), fit: BoxFit.cover,width: double.infinity,),)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13.0),
            child: Text(
              text,
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w400,
                  fontSize: screenHeight * 0.012,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13.0),
            child: Text(
              text1,
              style: GoogleFonts.montserrat(
                textStyle: TextStyle(
                  color: Color(0xFF000000),
                  fontWeight: FontWeight.w500,
                  fontSize: screenHeight * 0.012,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13.0),
            child: Row(
              children: [
                Text(
                  text2,
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFBBBBBB),
                      fontWeight: FontWeight.w300,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  text3,
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFFFE735C),
                      fontWeight: FontWeight.w300,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
