import 'package:flutter/material.dart';

class Categories extends StatelessWidget {
   Categories({super.key});

  final categories = ['All Coffee', 'Machiato', 'Latte', 'Americano'];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
          itemBuilder: (context, index){
          final selected = index == 0;
            return Container(
              alignment: Alignment.center,
              padding:EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color:selected ? Color(0xFFC67C4E) : Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                  categories[index],
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),

            );
          },
          separatorBuilder: (_,___) => SizedBox(width: 10),
          itemCount: categories.length),
    );
  }
}
