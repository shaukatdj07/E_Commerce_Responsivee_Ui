import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class PaymentAppbar extends StatelessWidget {
  const PaymentAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * .06,
      width: width * 1,
      decoration: BoxDecoration(
          // color: Colors.black
          ),
      child: Row(
        children: [
          IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: AppC.blueC,
              )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal:  93.0),
            child: Text(
              'Payment Method',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: AppC.blueC),
            ),
          )
        ],
      ),
    );
  }
}
