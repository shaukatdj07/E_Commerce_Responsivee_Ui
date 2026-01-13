import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice/dashboard/res/app_color.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: MyAppColor.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 120),
        child: Center(
          child: Column(
            children: [
              SizedBox(
                  height: height * .3,
                  width: width * .5,
                  child: SvgPicture.asset('assets/error.svg')),
              SizedBox(height: 80),
              Text(
                'Lost in Space!',
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 20),
              ),
              SizedBox(height: 30),
              Text(
                  'The page you looking for seems to be missing.\n  Please go back or visit the homepage'),
              SizedBox(height: 120),
              Container(
                height: height * .06,
                width: width * .8,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text('Back to home', style: TextStyle(color: Colors.white),),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
