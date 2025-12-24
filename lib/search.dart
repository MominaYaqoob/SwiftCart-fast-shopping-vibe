import 'package:ecommerce_app/productcard.dart';
import 'package:ecommerce_app/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'Models/Products.dart';


class Search extends StatefulWidget {
  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<Search> {
  late Future<List<Products>> productsFuture;
  Future<List<Products>> fetchProducts() async {
    final response =
    await http.get(Uri.parse('https://dummyjson.com/products'));

    if (response.statusCode == 200) {
      var data = json.decode(response.body)['products'];
      return data.map((item) => Products.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  @override
  void initState() {
    super.initState();
    productsFuture = fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(

      appBar: AppBar(backgroundColor: Colors.white,
        title: Row(
          children: [
            SizedBox(width: screenWidth*0.17),
            Image(
              height: screenHeight*0.040,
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

      ),drawer: Drawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: screenWidth*0.040),
          child: Column(
            children: [
              SizedBox(height: screenHeight*0.020),
            TextFormField(
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: screenHeight*0.010, horizontal: screenWidth*0.015),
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
            ),
              SizedBox(height: screenHeight*0.020),

              // Sort & Filter Row
              Row(
                children: [
                  Text(
                    'All Featured',
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600,
                    ),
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

              // PRODUCTS GRID
              FutureBuilder<List<Products>>(
                future: productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                        child: Text('Error: ${snapshot.error}')
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text('No products available'));
                  } else {
                    final products = snapshot.data!;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.all(8),
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: products[index]);
                      },
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
