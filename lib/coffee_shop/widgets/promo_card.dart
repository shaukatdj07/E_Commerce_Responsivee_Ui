import 'package:flutter/material.dart';

class PromoCard extends StatelessWidget {
  const PromoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height * .18,
      width: width * .7,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFC67C4E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: height * .04,
                  width: width * .24,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.all(Radius.circular(8.0))
                  ),
                  child: Center(child: Text('Promo', style: TextStyle(fontSize: 12, color: Colors.white),)),
                ),
               // SizedBox(height: 10),
                Text('Buy One get\none Free', style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),)
              ],
            ),
          ),
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage('assets/cir.jpg'),
          )
        ],
      ),
    );
  }
}
