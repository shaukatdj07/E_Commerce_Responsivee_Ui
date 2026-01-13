import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class TextFieldWidget extends StatelessWidget {
  String title;
  IconData icon;
  String controller;
   TextFieldWidget(this.title,this.icon, this.controller,{super.key});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextFormField(
        decoration: InputDecoration(
          //fillColor: Colors.tealAccent,
          filled: true,
          hintText: title,
          prefixIcon: Icon(icon,color: AppC.blueC,),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
