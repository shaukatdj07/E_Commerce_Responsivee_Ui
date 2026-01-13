import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class PaymentWidget extends StatelessWidget {
  String title;
  String image;
  TextStyle style = TextStyle();
  Color activeColor;
  PaymentWidget({required this.title, this.activeColor=const Color(0xFF4C53A5), required this.image,required this.style, super.key});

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
        border: Border.all(color: AppC.blueC),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Radio(
              value: '',
              groupValue: '',
              onChanged: (index) {},
              activeColor: activeColor,
            ),
            Text(
              title,
              style: style,
            ),
            Spacer(),
            Image.asset(image,height: 70,),
          ],
        ),
      ),
    );
  }
}
