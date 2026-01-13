import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/e_commerce/widgets/categories_items.dart';
import 'package:practice/e_commerce/widgets/item_list.dart';
import 'package:practice/e_commerce/widgets/new_products.dart';
import '../widgets/main_screen_appbar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MainScreenAppbar(),
            Container(
              margin: EdgeInsets.all(12),
              height: height * .2,
              width: width * .9,
              decoration: BoxDecoration(
                  image:
                      DecorationImage(image: AssetImage('assets/e/freed.png')),
                  color: AppC.lightPink,
                  borderRadius: BorderRadius.circular(30)),
            ),
            CategoriesItems('Title'),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ItemList(title: 'Watch', imageUrl: 'assets/e/1.jpg', price: 2000,),
                  ItemList(title: 'Shoes', imageUrl: 'assets/e/2.jpg', price: 1550,),
                  ItemList(title: 'Dress', imageUrl: 'assets/e/3.jpg', price: 1000,),
                  ItemList(title: 'Niklas', imageUrl: 'assets/e/4.jpg',price: 7000,),
                  ItemList(title: 'Sweeter', imageUrl: 'assets/e/5.jpg',price: 2500,),
                  ItemList(title: 'Glasses', imageUrl: 'assets/e/6.jpg',price: 500,),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Newest Products',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            NewProducts(firstImage: 'assets/e/1.jpg',secondImage: 'assets/e/2.jpg',),
            NewProducts(firstImage: 'assets/e/3.jpg',secondImage: 'assets/e/4.jpg',),
            NewProducts(firstImage: 'assets/e/5.jpg',secondImage: 'assets/e/6.jpg',),
            NewProducts(firstImage: 'assets/e/splash1.png',secondImage: 'assets/e/8.jpg',),
          ],
        ),
      ),
    );
  }
}
