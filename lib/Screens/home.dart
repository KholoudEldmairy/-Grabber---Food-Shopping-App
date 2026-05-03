import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grabber/Models/category_model.dart';
import 'package:grabber/Models/product_model.dart';
import 'package:grabber/Widgets/List_of)products.dart';
import 'package:grabber/Widgets/banners.dart';
import 'package:grabber/Widgets/categories.dart';
import 'package:grabber/Widgets/categoryTitle.dart';
import 'package:grabber/Widgets/productItem.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/banners/Slider 3.png",
    "assets/banners/Slider 2.png",
    "assets/banners/Slider 1.png"
  ];
  List<categoryModel> category = [
    categoryModel(name: "Fruits", image: "assets/category/fruit.png"),
    categoryModel(name: "Laundry", image: "assets/category/land.png"),
    categoryModel(name: "Milk & egg", image: "assets/category/milk.png"),
    categoryModel(name: "Vegetables", image: "assets/category/vege.png"),
    categoryModel(name: "Beverages", image: "assets/category/vegetables.png"),
  ];
  List<productModel> Product = [
    productModel(
        productName: "banana",
        productRate: "4.8",
        productPrice: "3.99",
        productImage: "assets/fruits/banana.png",
        productRateCount: "287"),
    productModel(
        productName: "Paper",
        productRate: "4.8",
        productPrice: "2.99",
        productImage: "assets/fruits/vlvl.png",
        productRateCount: "287"),
    productModel(
        productName: "Orange",
        productRate: "4.8",
        productPrice: "3.99",
        productImage: "assets/fruits/orange.png",
        productRateCount: "287"),
  ];
  @override
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      automaticallyImplyLeading: false, // بديل أفضل لـ SizedBox.shrink
      title: Row(
        children: [
          SvgPicture.asset("assets/icons/Icons (1).svg"),
          const SizedBox(width: 10),
          const Text(
            "61 Hopper street..",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 10),
          SvgPicture.asset("assets/icons/arr.svg"),
          const Spacer(),
          SvgPicture.asset("assets/icons/Icons.svg"),
        ],
      ),
    ),
    body:  SingleChildScrollView(
            scrollDirection: Axis.vertical,
      child: Column(
          children: [
            /// 1. Banner
            banners(items: items),
            const SizedBox(height: 15),
      
            /// 2. Categories
            categories(category: category),
            const SizedBox(height: 15),
      
            /// 3. Title
            categoryTitle(),
            const SizedBox(height: 8),
      
            /// 4. List of Products (تم حذف الـ Expanded ووضع SizedBox)
            SizedBox(
              height: 250, // حددي الارتفاع المناسب لكارت المنتج الخاص بكِ
              child: listOfProducts(Product: Product),
            ),
      
            const SizedBox(height: 15),
      
            /// 5. Green Container (الـ Row الأخضر)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFF0CA201),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    // نستخدم Expanded هنا لأن الـ Container الأب (الأخضر) له عرض محدد
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(4.0), // زيادة الـ Padding لتوسيط الدوائر
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: ClipOval(
                                  child: Image.asset(
                                    "assets/category/milk.png",
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  Container(
                    
                  ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10), // مسافة في نهاية الصفحة
          ],
        ),
    ),
    
  );
}}

