import 'package:flutter/material.dart';
import 'Models/Products.dart';

class ProductCard extends StatelessWidget {
  final Products product;
  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Make image take available space but not overflow
          Expanded(
            child: Container(
              width: double.infinity,
              child: Image.network(
                product.thumbnail ?? '',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              '${product.title}',
              style: TextStyle(fontSize: screenHeight*0.010, color: Colors.black,fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Text(
                  '${product.brand}',
                  style: TextStyle(fontSize:screenHeight*0.010, color: Colors.black),
                ),
                Spacer(),
                Text(
                  '\$${product.price}',
                  style: TextStyle(fontSize: screenHeight*0.014, color: Colors.green,fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              '${product.category}',
              style: TextStyle(fontSize:screenHeight*0.010, color: Colors.black),
            ),
          ),
          SizedBox(height: screenHeight*0.008,)
        ],
      ),
    );
  }
}
