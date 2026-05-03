import 'package:flutter/material.dart';

class categoryTitle extends StatelessWidget {
  const categoryTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment:MainAxisAlignment.spaceBetween,
        children: [
        Text("Fruits" ,style: TextStyle(fontSize:18,fontWeight: FontWeight.bold ),),
        Text("See all" , style: TextStyle(fontSize:15,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 12, 162, 1)),)
      ],),
    );
  }
}
