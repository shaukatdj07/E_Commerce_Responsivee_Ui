import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/e_commerce/widgets/non_active_payment.dart';
import 'package:practice/e_commerce/widgets/payment_appbar.dart';
import 'package:practice/e_commerce/widgets/payment_widget.dart';

import '../widgets/container_widget.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  //Not Complete it
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PaymentAppbar(),
            SizedBox(height: 30),
            PaymentWidget(
              activeColor: Color(0xFF4C53A5),
              title: 'Amazon Pay',
              image: 'assets/e/A.png',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            NonPaymentWidget(
              title: 'Credit Card',
              image: 'assets/e/card.png',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: AppC.greyC),
            ),
            SizedBox(height: 16),
            NonPaymentWidget(
              title: 'Paypal',
              image: 'assets/e/pay.png',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: AppC.greyC),
            ),
            SizedBox(height: 16),
            NonPaymentWidget(
              title: 'Google Pay',
              image: 'assets/e/gpay.png',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: AppC.greyC),
            ),
            SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sub Total',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppC.greyC),
                  ),
                  Text('\$3000',style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold,),)
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Shipping fee',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppC.greyC),
                  ),
                  Text('\$30',style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
                ],
              ),
            ),
            Divider(
              thickness: 2,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sub Total',
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text('\$3030',style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppC.redC),)
                ],
              ),
            ),
            SizedBox(height: 30),
            InkWell(
                onTap: () {},
                child: ContainerWidget('Place Order')),
          ],
        ),
      ),
    );
  }
}
