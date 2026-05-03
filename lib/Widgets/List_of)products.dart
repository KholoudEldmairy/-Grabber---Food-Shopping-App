import 'package:flutter/material.dart';
import 'package:grabber/Models/product_model.dart';
import 'package:grabber/Widgets/productItem.dart';

class listOfProducts extends StatelessWidget {
  const listOfProducts({
    super.key,
    required this.Product,
  });

  final List<productModel> Product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280, // نفس الارتفاع المناسب لتصميمك
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Product.length,
        itemBuilder: (context, index) {
          return productItem(product: Product[index]);
        },
      ),
    );
  }
}
