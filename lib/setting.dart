import 'package:ecommerce_app/profile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Models/Products.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  TextEditingController searchController = TextEditingController();

  List<Products> displayProducts = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchDefaultProducts(); // show 1st time products
  }


  Future<void> fetchDefaultProducts() async {
    setState(() => isLoading = true);

    final response = await http.get(
      Uri.parse("https://dummyjson.com/products"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body)["products"] as List;
      setState(() {
        displayProducts = data.map((json) => Products.fromJson(json)).toList();
        isLoading = false;
      });
    }
  }

  // 🔎 Search API
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      fetchDefaultProducts();
      return;
    }

    setState(() => isLoading = true);

    final url = "https://dummyjson.com/products/search?q=$query";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body)["products"] as List;

      setState(() {
        displayProducts = data.map((json) => Products.fromJson(json)).toList();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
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

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search product...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: searchProducts,
            ),
          ),


          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: EdgeInsets.all(10),
                    itemCount: displayProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) {
                      final p = displayProducts[index];

                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.network(
                                p.thumbnail,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),


                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                p.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    '${p.brand}',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Spacer(),
                                  Text(
                                    '\$${p.price}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.green,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: screenHeight*0.010),
                            Padding(
                              padding:  EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                '${p.thumbnail}',
                                style: TextStyle(
                                  fontSize: screenHeight*0.010,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
