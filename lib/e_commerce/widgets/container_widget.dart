import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class ContainerWidget extends StatelessWidget {
  String title;
  ContainerWidget(this.title,{super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * .05,
      width: width * .9,
      decoration: BoxDecoration(
        color: AppC.blueC,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
          child: Text(title,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppC.whiteC))),
    );
  }
}
