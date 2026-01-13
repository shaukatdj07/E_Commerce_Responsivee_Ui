import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class CategoriesItems extends StatelessWidget {
  final String title;
  const CategoriesItems(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int i = 1; i < 6; i++)
            Container(
              margin: EdgeInsets.all(8),
              height: height * .05,
              width: width * .20,
              decoration: BoxDecoration(
                color: AppC.borderGray,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    //color: AppC.blueC
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
