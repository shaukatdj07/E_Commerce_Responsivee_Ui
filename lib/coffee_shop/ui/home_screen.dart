import 'package:flutter/material.dart';
import 'package:practice/coffee_shop/res/my_app_color.dart';
import 'package:practice/coffee_shop/ui/ui_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: height * 1,
          width: width * 1,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/splash.jpg'),
            ),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Fall in Love with\nCoffee in Blissful\n          Delight!',
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              SizedBox(height: 10),
              Text(
                'Welcome to our cozy Coffee corner,\n where every cup is a delightful for you',
                style: TextStyle(color: MyAppColor.colorFive),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> UIScreen()));
                },
                child: Container(
                  height: height * .05,
                  width: width * .7,
                  decoration: BoxDecoration(
                    color: MyAppColor.colorBrown,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text('Get Started'),
                  ),
                ),
              ),
              SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }
}
