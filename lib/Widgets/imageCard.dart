
import 'package:flutter/material.dart';
import 'package:grabber/Models/product_model.dart';

class imageCard extends StatelessWidget {
  const imageCard({
    super.key,
    required this.product,required this.onTap,
  });
final Function()? onTap;
  final productModel product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset(
                product.productImage,
                width: 136,
              ),
            ),
          ),
          
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap:onTap ,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 16,
              child: Icon(Icons.add)),
          )),
        ],
      ),
    );
  }
}
