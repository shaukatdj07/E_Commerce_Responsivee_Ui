import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class NonPaymentWidget extends StatelessWidget {
  String title;
  String image;
  TextStyle style = TextStyle();
  NonPaymentWidget({required this.title, required this.image,required this.style, super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * .07,
      width: width * .9,
      decoration: BoxDecoration(
        // color: Colors.black,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppC.greyC),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.all(10),
              height: 18,
              width: 18,
              decoration: BoxDecoration(
               // color: AppC.white,
                borderRadius: BorderRadius.circular(10),
                border: BoxBorder.all(
                  color: AppC.greyC,
                )
              ),
            ),
            Text(
              title,
              style: style,
            ),
            Spacer(),
            Image.asset(image,height: 30,),
          ],
        ),
      ),
    );
  }
}
