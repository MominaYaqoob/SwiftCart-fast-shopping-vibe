import 'package:ecommerce_app/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'homescreen_components.dart';

class Trendingproducts extends StatefulWidget {
  const Trendingproducts({super.key});
  @override
  State<Trendingproducts> createState() => _TrendingproductsState();
}

List<Widget> Tile = [
  Container5(
    image: 'assets/51.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/52.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/53.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/54.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/55.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/56.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/57.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/51.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/52.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/53.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/54.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/55.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/56.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/57.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/51.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/52.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/53.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/54.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/55.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/56.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/57.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/51.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/52.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/53.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/54.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/55.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container5(
    image: 'assets/56.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container5(
    image: 'assets/57.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
];

class _TrendingproductsState extends State<Trendingproducts> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width:screenWidth*0.07),
            Image(
              height:screenHeight*0.04,
              width: screenWidth*0.04,
              image: AssetImage('assets/splash.png'),
            ),
            Text(
              'Stylish',
              style: GoogleFonts.libreCaslonText(
                textStyle: TextStyle(
                  color: Color(0xFF4392F9),
                  fontWeight: FontWeight.w700,
                  fontSize:screenHeight*0.022,
                ),
              ),
            ),
            Spacer(),
            Container(
              height: screenHeight * 0.048,
              width: screenWidth * 0.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Profile()),
                  );
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/10.jpg'),
                ),
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal:screenWidth*0.040 ),
        child: Column(
          children: [
            SizedBox(height: screenHeight*0.02),
            Searchbar(),
            SizedBox(height: screenHeight*0.02),
            Row(
              children: [
                Text(
                  '52,082+ Iteams ',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w600,
                      fontSize: screenHeight * 0.018,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  'Sort',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
                SizedBox(width: screenWidth*0.01),
                Icon(CupertinoIcons.arrow_up_arrow_down, weight: 16),
                SizedBox(width: screenWidth*0.030),
                Text(
                  'Filter',
                  style: GoogleFonts.montserrat(
                    textStyle: TextStyle(
                      color: Color(0xFF000000),
                      fontWeight: FontWeight.w400,
                      fontSize: screenHeight * 0.012,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Icon(Icons.filter_alt_outlined, weight: 16),
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical:screenHeight*0.02),
                child: GridView.custom(
                  gridDelegate: SliverWovenGridDelegate.count(
                    crossAxisCount: 2,
                    pattern: [
                      WovenGridTile(5 / 5),
                      WovenGridTile(5 / 7, crossAxisRatio: 0.9),
                    ],
                  ),
                  childrenDelegate: SliverChildBuilderDelegate(
                    (context, index) => Tile[index],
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
