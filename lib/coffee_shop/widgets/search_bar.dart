import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              fillColor: Color(0xFFF0F0F0),
              filled: true,
              prefixIcon: Icon(Icons.search),
              hintText: 'Search Coffee',
              hintStyle: TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: Color(0xFFC67C4E),
              borderRadius: BorderRadius.circular(14)
          ),
          child: Icon(Icons.tune, color: Colors.white),
        )
      ],
    );
  }
}
