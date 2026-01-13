import 'package:flutter/material.dart';
import 'package:practice/e_commerce/widgets/oder_appbar.dart';
import 'package:practice/e_commerce/widgets/oder_confirm_widget.dart';

class ConfirmOrderScreen extends StatelessWidget {
  const ConfirmOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderAppbar(),
            SizedBox(height: 40),
            OderConfirmWidget(),
          ],
        ),
      ),
    );
  }
}
