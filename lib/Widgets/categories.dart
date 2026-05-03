import 'package:flutter/material.dart';
import 'package:grabber/Models/category_model.dart';

class categories extends StatelessWidget {
  const categories({
    super.key,
    required this.category,
  });

  final List<categoryModel> category;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(category.length, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle
                  ),
                  width: 70,
                  height: 70,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      category[index].image,
                      width: 50,
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Text(category[index].name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
              ],
            ),
          );
        }),
      ),
    );
  }
}

