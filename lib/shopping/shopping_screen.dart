import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:practice/dashboard/res/app_color.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
     backgroundColor: Color(0xFFF3C8C8),
      body: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: Center(
          child: Column(
            children: [
              Text(
                'TOKOTO',
                style: TextStyle(
                    color: Color(
                      0xFFFF7643,
                    ),
                    fontWeight: FontWeight.bold,
                    fontSize: 32),
              ),
              SizedBox(height: 5),
              Text("Welcome to Tokoto, Let's shop!"),
              SizedBox(height: height* .08),
              Container(
               height: height *.5,
                width: width * .9,
                decoration: BoxDecoration(
                  //color: MyAppColor.backgroundColor
                ),
                child: SvgPicture.asset('assets/sp.svg'),
              ),
              SizedBox(height: 20),
              Container(
                height: height* .05,
                width: width* .9,
                decoration: BoxDecoration(
                  color: Color(0xFFFF7643),
                  borderRadius: BorderRadius.circular(16)
                ),
                child: Center(child: Text('Continue', style: TextStyle(color: Colors.white),),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
