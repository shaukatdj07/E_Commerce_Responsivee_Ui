import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';

class OderConfirmWidget extends StatelessWidget {
  const OderConfirmWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Text('Shipping Address',style:
          TextStyle(fontSize: 16, fontWeight: FontWeight.bold,)),
          SizedBox(height: 10),
          Container(
            height: height * .15,
            width: width * 1,
            decoration: BoxDecoration(
              color: AppC.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppC.greyC
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Row(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Text('Shaukat',style:
                       TextStyle(fontSize: 16, fontWeight: FontWeight.bold,)),
                       InkWell(
                         onTap: (){},
                         child: Text('Change',style:
                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppC.redC)),
                       ),
                     ],
                   ),
                   SizedBox(height: 10),
                   Text('House Number 04, Sector Number 07,Phase 3,Hayatabad, Peshawar, Khyber Pakhtunkhwa, Pakistan', style: TextStyle(fontSize: 16,),)
                 ],
              ),
            ),
           ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Payment Method',style:
              TextStyle(fontSize: 16, fontWeight: FontWeight.bold,)),
              Text('Change',style:
              TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppC.redC))
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Container(
                height:height * .06,
                width:width * .22,
                decoration: BoxDecoration(
                  color: AppC.greyC,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage('assets/e/Master.png')
                  )
                ),
              )
            ],
          ),
      ],
      ),
    );
  }
}
