import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/e_commerce/screens/cart_screen.dart';


class MainScreenAppbar extends StatelessWidget {
   MainScreenAppbar({super.key});

  final TextEditingController _searchC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              //margin: EdgeInsets.only(top: 20.0, left: 4),
              height: height * .07,
              width: width * .7,
              decoration: BoxDecoration(
                ///Change the Color
                color: AppC.greyC.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _searchC,
                    enabled: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      hintText: 'Find your product',
                      hintStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      prefixIcon: Icon(Icons.search,size: 30, color: AppC.blueC,)
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> CartScreen()));
              },
              child: Container(
                margin: EdgeInsets.only(right: 8),
                height: height * .07,
                width: width * .2,
                decoration: BoxDecoration(
                  color: AppC.greyC.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(CupertinoIcons.cart_fill_badge_plus, color: AppC.blueC, size: 35,),
              ),
            )
          ],
        ),
      ),
    );
  }
}
