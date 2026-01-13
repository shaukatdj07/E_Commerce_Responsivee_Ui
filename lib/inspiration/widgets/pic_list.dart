
import 'package:flutter/material.dart';

class PicList extends StatefulWidget {
  const PicList({super.key});

  @override
  State<PicList> createState() => _PicListState();
}

class _PicListState extends State<PicList> {
  final List<String> picList = [
    'assets/bur.jpg',
    'assets/ch.jpg',
    'assets/cir.jpg',
    'assets/home.jpg',
    'assets/piz.jpg',
    'assets/splash.jpg',
    'assets/try.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: picList.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Image.asset(
                  picList[index],
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(picList[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
