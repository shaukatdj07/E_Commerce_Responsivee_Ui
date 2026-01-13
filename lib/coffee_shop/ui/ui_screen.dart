import 'package:flutter/material.dart';
import 'package:practice/coffee_shop/widgets/categories.dart';
import 'package:practice/coffee_shop/widgets/coffee_grid.dart';
import 'package:practice/coffee_shop/widgets/header.dart';
import 'package:practice/coffee_shop/widgets/promo_card.dart';
import 'package:practice/coffee_shop/widgets/search_bar.dart';

class UIScreen extends StatelessWidget {
  const UIScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFFC67C4E),
        unselectedItemColor: Color(0xFFF0F0F0),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none_outlined), label: 'Notification'),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Header(),
              SizedBox(height: 20),
             SearchBarWidget(),
              SizedBox(height: 20),
              PromoCard(),
              SizedBox(height: 20),
              Categories(),
              SizedBox(height: 20),
              CoffeeGrid(),
            ],
          ),
        ),
      ),
    );
  }
}

