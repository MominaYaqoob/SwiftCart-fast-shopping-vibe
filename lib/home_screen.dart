import 'package:ecommerce_app/homepage.dart';
import 'package:ecommerce_app/search.dart';
import 'package:ecommerce_app/setting.dart';
import 'package:ecommerce_app/shoppingpage.dart';
import 'package:ecommerce_app/trendingproducts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _selectedIndex=0;
  void _navigateBottomBar(int index){
    setState(() {
      _selectedIndex=index;
    });
  }
  final List<Widget>_pages=[
Homepage(),
    Trendingproducts(),
    Shoppingpage(),
  Search(),
   Setting()
  ];
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return Scaffold(
     bottomNavigationBar:
     BottomNavigationBar(
         items: [
    BottomNavigationBarItem(icon: Icon(CupertinoIcons.home,),label: 'Home'),
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.heart,),label: 'Wishlist'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined),label: 'shop'),
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.search),label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'Setting')
      ],
     currentIndex: _selectedIndex,
     onTap:_navigateBottomBar ,
     type: BottomNavigationBarType.fixed,
     ),
      body: _pages[_selectedIndex],
    );
  }
}
