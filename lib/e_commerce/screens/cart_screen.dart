import 'package:flutter/material.dart';
import 'package:practice/e_commerce/screens/confirm_order_screen.dart';
import 'package:practice/e_commerce/widgets/container_widget.dart';

import '../widgets/cart_appbar.dart';
import '../widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              CartAppbar(),
              SizedBox(height: 10),
              CartItem(
                image: 'assets/2.png',
                title: 'Watch',
                price: 3000,
              ),
              CartItem(
                image: 'assets/5.png',
                title: 'Bag',
                price: 2000,
              ),
              CartItem(
                image: 'assets/6.png',
                title: 'Shoes',
                price: 3500,
              ),
              CartItem(
                image: 'assets/7.png',
                title: 'Watch',
                price: 1000,
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Select All',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: BoxBorder.all(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 2,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Payment',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('\$2000',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold))
                  ],
                ),
              ),
              SizedBox(height: 30),
              InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ConfirmOrderScreen()
                        )
                    );
                  },
                  child: ContainerWidget('Checkout')
              ),
            ],
          ),
        ),
      ),
    );
  }
}
