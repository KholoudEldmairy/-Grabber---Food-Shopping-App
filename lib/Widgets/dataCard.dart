
import 'package:flutter/material.dart';
import 'package:grabber/Models/product_model.dart';

class dataCard extends StatelessWidget {
  const dataCard({
    super.key,
    required this.product,
  });

  final productModel product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.productName,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/icons/star.png",
                width: 16,
                height: 16,
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                  "${product.productRate} (${product.productRateCount})"),
            ],
          ),
          Text(
            "\$ ${product.productPrice}",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
