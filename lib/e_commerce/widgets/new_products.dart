import 'package:flutter/material.dart';
import '../color/app_color.dart';

class NewProducts extends StatelessWidget {
  String firstImage;
  String secondImage;
   NewProducts({required this.firstImage,required this.secondImage, super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //for (int i = 1; i < 3; i++)
          Container(
            margin: EdgeInsets.all(8),
            height: height * .2,
            width: width * .4,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(firstImage)),
              color: AppC.borderGray,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0, left: 12.0),
                  child: Icon(
                    Icons.favorite,
                    color: AppC.redC,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0, right: 12.0),
                  child: Icon(
                    Icons.shopping_cart,
                    color: AppC.blueC,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(8),
            height: height * .2,
            width: width * .4,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(secondImage)),
              color: AppC.borderGray,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [

                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0, left: 12.0),
                  child: Icon(
                    Icons.favorite,
                    color: AppC.redC,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0, right: 12.0),
                  child: Icon(
                    Icons.shopping_cart,
                    color: AppC.blueC,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
