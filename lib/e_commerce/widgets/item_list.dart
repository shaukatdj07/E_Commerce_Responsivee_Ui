import 'package:flutter/material.dart';
import '../color/app_color.dart';

class ItemList extends StatelessWidget {
  String title;
  String imageUrl;
  int price;
  ItemList(
      {required this.title,
      required this.imageUrl,
      required this.price,
      super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //for (int i = 1; i < 6; i++)
          Container(
            margin: EdgeInsets.all(8),
            height: height * .20,
            width: width * .9,
            decoration: BoxDecoration(
              //color: AppC.borderGray,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.all(8),
                  height: height * .18,
                  width: width * .4,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.cover, image: AssetImage(imageUrl)),
                    color: AppC.borderGray,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, right: 3),
                  child: Column(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Text(
                        "Stylish timepiece\ndesigned for everyday\nwear and elegance",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(
                            Icons.star,
                            //color: AppC.blueC,
                          ),
                          Text('(58)'),
                          SizedBox(width: 40),
                          Text(
                            price.toString(),
                            style: TextStyle(
                                color: AppC.blueC,
                                fontSize: 25,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      )
                    ],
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
