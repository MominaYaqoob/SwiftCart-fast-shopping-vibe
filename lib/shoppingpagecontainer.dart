import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
class Shoppingpagecontainer extends StatefulWidget {
  const Shoppingpagecontainer({super.key});
  @override
  State<Shoppingpagecontainer> createState() => _ShoppingpagecontainerState();
}

class _ShoppingpagecontainerState extends State<Shoppingpagecontainer> {
  final PageController _pageController = PageController();


final List<String> _images = [

  'assets/shoes.jpg',
    'assets/21.jpg',
    'assets/22.jpg',
    'assets/23.jpg',
  ];
  @override
  void dispose(){
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.of(context).size.width;
    double screenHeight= MediaQuery.of(context).size.height;
    return     Container(
      height: screenHeight*0.235,
      width: screenWidth*4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
            itemCount: _images.length,
            itemBuilder: (context , index){
            return ClipRRect(
                borderRadius: BorderRadius.circular(15),child: Image(image: AssetImage(_images[index]

            ),
              fit: BoxFit.cover,
            ));

              })),
          
      SizedBox(height: screenHeight*0.01),
          Center(
            child: SmoothPageIndicator(
              controller: _pageController,
              count: _images.length,
              effect: WormEffect(
                dotHeight: 10.0,
                dotWidth: 10.0,
                activeDotColor: Color(0xFFF83758),
                dotColor: Colors.grey,
              ),
            ),
          ),
          ]
          ),
    );


  }
  }

