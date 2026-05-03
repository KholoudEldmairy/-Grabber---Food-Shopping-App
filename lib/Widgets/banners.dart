
import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';

class banners extends StatelessWidget {
  const banners({
    super.key,
    required this.items,
  });

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return FlutterCarousel.builder(
      itemCount: items.length,
      itemBuilder:
          (BuildContext context, int itemIndex, int pageViewIndex) =>
              Image.asset(items[itemIndex]),
      options: FlutterCarouselOptions(
        height: 170,
        aspectRatio: 1,
        viewportFraction: 0.7,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        autoPlayCurve: Curves.fastOutSlowIn,
        autoPlayAnimationDuration: Duration(seconds: 3),
        enlargeCenterPage: true,
      ),
    );
  }
}

