import 'dart:convert';
import 'package:ecommerce_app/productcard.dart';
import 'package:ecommerce_app/profile.dart';
import 'package:ecommerce_app/sign_in.dart';
import 'package:ecommerce_app/splash_screen.dart';
import 'package:ecommerce_app/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

import 'Models/Posts_model.dart';
import 'Models/Products.dart';
import 'homepage_component.dart';
import 'homescreen_components.dart';
import 'main.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

List<Widget> _list = [
  Listimages(image: 'assets/21.jpg', text: 'Beauty'),
  Listimages(image: 'assets/22.jpg', text: 'Fashion'),
  Listimages(image: 'assets/23.jpg', text: 'Kids'),
  Listimages(image: 'assets/24.jpg', text: 'Mens'),
  Listimages(image: 'assets/25.jpg', text: 'Womens'),
  Listimages(image: 'assets/21.jpg', text: 'Beauty'),
  Listimages(image: 'assets/22.jpg', text: 'Fashion'),
];

List<Widget> _container = [
  Container4(
    image: 'assets/43.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
  Container4(
    image: 'assets/44.png',
    text: 'Labbin White \nSneakers\nFor Men and Female',
    text2: '₹650',
    text1: '₹1250',
    text3: '70% off',
  ),
  Container4(
    image: 'assets/43.png',
    text: 'IWC Schaffhausen \n2021 Pilots Watch \n"SIHH 2019" 44mm',
    text2: '₹650',
    text1: '₹1599',
    text3: '60% off',
  ),
];

class _HomepageState extends State<Homepage> {
  ThemeMode _themeMode = ThemeMode.light;  // Manage theme mode

  // ✅ ADDING API METHOD HERE FIXED YOUR ERROR
  Future<List<PostsModel>> getPostApi() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'User-Agent': 'Mozilla/5.0', 'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return List<PostsModel>.from(
        data.map((item) => PostsModel.fromJson(item)),
      );
    } else {
      throw Exception("Error loading posts");
    }
  }
  Future<List<Products>> fetchProducts() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/products"));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      List products = jsonData["products"];

      return products.map((p) => Products.fromJson(p)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
  FirebaseAuth auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return MaterialApp(
        themeMode: _themeMode,  // Set theme mode here
        theme: ThemeData.light(),  // Light theme
        darkTheme: ThemeData.dark(),  // Dark theme
        home: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                SizedBox(width: screenWidth*0.18),
                Image(
                  height: screenHeight*0.050,
                  width: screenWidth*0.080,
                  image: AssetImage('assets/splash.png'),
                ),
                Text(
                  'Stylish',
                  style: GoogleFonts.libreCaslonText(
                    textStyle: TextStyle(
                      color: Color(0xFF4392F9),
                      fontWeight: FontWeight.w700,
                      fontSize: screenHeight*0.022,
                    ),
                  ),
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Profile()),
                    );
                  },
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/10.jpg'),
                    radius: 18,
                  ),
                ),
              ],
            ),
            actions: [
              PopupMenuButton(
                icon: Icon(Icons.more_vert_outlined),
                onSelected: (value) {
                  if (value == '1') {
                    setState(() {
                      _themeMode = ThemeMode.dark;
                    });
                  } else if (value == '2') {
                    setState(() {
                      _themeMode = ThemeMode.light;
                    });
                  } else if (value == '3') {
                    auth.signOut().then((value){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignIn()),
                      );
                    }).onError((error, stackTrace){
                      Utils().toastMessage(error.toString());
                    });

                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(value: '1', child: Text('Dark theme')),
                  PopupMenuItem(value: '2', child: Text('Light theme')),
                  PopupMenuItem(value: '3', child: Text('Logout')),
                ],
              ),
            ],
          ),
          drawer: Drawer(
            child: Column(
              children: [
                DrawerHeader(
                  child: Center(
                    child: Text(
                      'Post (List)',
                      style: TextStyle(
                        color: Color(0xFFFD6E87),
                        fontSize: screenHeight*0.040,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: FutureBuilder<List<PostsModel>>(
                    future: getPostApi(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Error: ${snapshot.error}",
                            style: TextStyle(color: Colors.red),
                          ),
                        );
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(child: Text("No posts available"));
                      }

                      final posts = snapshot.data!;

                      return SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            border: TableBorder.all(color: Colors.grey),
                            headingRowColor: MaterialStateColor.resolveWith(
                                  (states) => Color(0xFFFD6E87),
                            ),
                            columnSpacing: 20,
                            dataRowHeight: 60,
                            columns: const [
                              DataColumn(
                                label: Text(
                                  'ID',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'Title',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'Body',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                            rows: posts.map((post) {
                              return DataRow(
                                cells: [
                                  DataCell(
                                    Text(
                                      post.id.toString(),
                                      style: TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  DataCell(
                                    SizedBox(
                                      width: screenWidth*0.2,
                                      child: Text(
                                        post.title ?? '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(color: Colors.black87),
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    SizedBox(
                                      width: screenWidth*0.6,
                                      child: Text(
                                        post.body ?? '',
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(color: Colors.black54),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.040),
          child: Column(
            children: [
              SizedBox(height: screenHeight*0.020),
              Searchbar(),
              SizedBox(height: screenHeight*0.020),
              Row(
                children: [
                  Text(
                    'All Featured',
                    style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  Text("Sort"),
                  SizedBox(width: screenWidth*0.010),
                  Icon(CupertinoIcons.arrow_up_arrow_down),
                  SizedBox(width: screenWidth*0.030),
                  Text("Filter"),
                  SizedBox(width: screenWidth*0.010),
                  Icon(Icons.filter_alt_outlined),
                ],
              ),
              SizedBox(height: screenHeight*0.020),

              SizedBox(
                height: screenHeight * 0.1,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _list.length,
                  itemBuilder: (context, index) => _list[index],
                ),
              ),

              SizedBox(height: screenHeight*0.020),
              HomepageComponent(),
              SizedBox(height: screenHeight*0.020),

              Container3(
                icon: CupertinoIcons.alarm,
                text: 'Deal of the Day',
                text2: '22h 55m 20s remaining ',
                bcolor: Color(0xFF4392F9),
              ),

              SizedBox(height: screenHeight*0.020),
              SizedBox(
                height: screenHeight*0.170,

                child: FutureBuilder<List<Products>>(
                  future: fetchProducts(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }

                    final products = snapshot.data!;

                    return GridView.builder(
                      scrollDirection: Axis.horizontal,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,      // show 1 product vertically
                        childAspectRatio: 0.8,  // adjust card width/height
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: screenWidth*0.200,
                          child: ProductCard(product: products[index]),
                        );
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: screenHeight*0.020),
              Container(
                height: screenHeight*0.084,
                child: Row(
                  children: [
                    Image(image: AssetImage('assets/30.png')),
                    SizedBox(width: screenWidth*0.060),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('Special Offers'),
                            SizedBox(width: screenWidth*0.015),
                            Image(image: AssetImage('assets/32.png')),
                          ],
                        ),
                        Text(
                          'We make sure you get the \noffer you need at best prices',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Container(
                color: Color(0x94FFFFFF),
                height: screenHeight*0.172,
                width: screenWidth*2,
                child: Row(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: screenHeight*0.171,
                          width: screenWidth*0.11,
                          child: Image(image: AssetImage('assets/01.png')),
                        ),
                        Container(
                          height: screenHeight*0.17,
                          width: screenWidth*0.3,
                          child: Image(image: AssetImage('assets/02.png')),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Center(
                            child: Container(
                              height: screenHeight*0.15,
                              width: screenWidth*0.45,
                              child: Image(image: AssetImage('assets/03.png')),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Flat and Heels',
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFF232327),
                              fontWeight: FontWeight.w500,
                              fontSize: screenHeight * 0.016,
                            ),
                          ),
                        ),
                        Text(
                          'Stand a chance to get rewarded',
                          style: GoogleFonts.montserrat(
                            textStyle: TextStyle(
                              color: Color(0xFF232327),
                              fontWeight: FontWeight.w400,
                              fontSize: screenHeight * 0.010,
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight*0.020),
                        Container(
                          height: screenHeight*0.032,
                          width: screenWidth*0.2,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Color(0xFFF83758),
                            border: Border.all(
                              color: Color(0xFFF83758),
                              width: 2,
                            ),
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
              SizedBox(height: screenHeight*0.020),
              Container3(
                icon: CupertinoIcons.calendar,
                text: 'Trending Products ',
                text2: 'Last Date 29/02/22',
                bcolor: Color(0xFFFD6E87),
              ),
              SizedBox(height: screenHeight*0.020),
              SizedBox(
                height: screenHeight * 0.2,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: _container.length,
                  itemBuilder: (context, index) {
                    return Container(child: _container[index]);
                  },
                ),
              ),
              SizedBox(height: screenHeight*0.020),
              Container(
                height: screenHeight*0.3,
                width: screenWidth*5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image(image: AssetImage('assets/40.png')),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'New Arrivals ',
                        style: GoogleFonts.montserrat(
                          textStyle: TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.020,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.019),
                      child: Row(
                        children: [
                          Text(
                            'Summer’ 25 Collections',
                            style: GoogleFonts.montserrat(
                              textStyle: TextStyle(
                                color: Color(0xFF000000),
                                fontWeight: FontWeight.w400,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                          ),
                          SizedBox(width: screenWidth*0.030),
                          Container(
                            height: screenHeight*0.032,
                            width: screenWidth*0.25,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Color(0xFFF83758),
                              border: Border.all(
                                color: Color(0xFFF83758),
                                width: 2,
                              ),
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
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: screenHeight*0.6,
                width: screenWidth*0.9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding:  EdgeInsets.all(10.0),
                      child: Text(
                        'Sponserd',
                        style: GoogleFonts.montserrat(
                          textStyle: TextStyle(
                            color: Color(0xFF000000),
                            fontWeight: FontWeight.w500,
                            fontSize: screenHeight * 0.022,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight*0.020),
                    Image(image: AssetImage('assets/42.png')),
                    SizedBox(height: screenHeight*0.020),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          Text(
                            'up to 50% Off',
                            style: GoogleFonts.montserrat(
                              textStyle: TextStyle(
                                color: Color(0xFF000000),
                                fontWeight: FontWeight.w700,
                                fontSize: screenHeight * 0.016,
                              ),
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.navigate_next_outlined),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight*0.040),
            ],
          ),
        ),
      ),
        )
    );
  }
}
