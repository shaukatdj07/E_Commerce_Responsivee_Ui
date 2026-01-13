import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Location', style: TextStyle(color: Colors.grey, fontSize: 12),),
        SizedBox(height: 10),
        Text('Islamabad, Pakistan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,),)
      ],
    );
  }
}
