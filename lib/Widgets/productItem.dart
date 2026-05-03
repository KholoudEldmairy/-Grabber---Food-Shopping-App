import 'package:flutter/material.dart';
import 'package:grabber/Models/product_model.dart';
import 'package:grabber/Widgets/dataCard.dart';
import 'package:grabber/Widgets/imageCard.dart';

class productItem extends StatelessWidget {
  const productItem({super.key, required this.product});
  final productModel product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            imageCard(product: product, onTap: (){}),
            dataCard(product: product),
          ],
        ),
      ),
    );
  }
}
