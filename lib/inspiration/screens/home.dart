import 'package:flutter/material.dart';
import 'package:practice/inspiration/widgets/header.dart';
import 'package:practice/inspiration/widgets/pic_list.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Column(
        children: [
          SizedBox(height: 40),
          Header(),
          SizedBox(height: 10),
          PicList(),
        ],
      ),
    );
  }
}
