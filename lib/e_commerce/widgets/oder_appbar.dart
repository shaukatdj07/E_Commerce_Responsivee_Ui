import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class OrderAppbar extends StatelessWidget {
  const OrderAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * .04,
      width: width * 1,
      decoration: BoxDecoration(
        //color: AppC.blackC
      ),
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back, size: 30,)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 100),
            child: Text('Confirm Order', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
          ),
        ],
      ),
    );
  }
}
