import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/e_commerce/screens/login_screen.dart';

import '../widgets/container_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppC.whiteC,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.only(top: 280, left: 30),
              height: height * .4,
              width: width * .6,
              decoration: BoxDecoration(
                image:
                    DecorationImage(image: AssetImage('assets/e/splasht.png')),
              ),
              child: Text(
                'Free Delivery',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                  "Get your favorite products delivered to your doorstep at no extra cost. Fast, reliable, and completely free shop with ease and convenience today.",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
              ),
            ),
            SizedBox(height: 60),
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
              },
              child: ContainerWidget(
                "Let's Shop",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
