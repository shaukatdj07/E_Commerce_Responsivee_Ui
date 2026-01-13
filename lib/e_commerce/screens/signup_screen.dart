import 'package:flutter/material.dart';
import 'package:practice/e_commerce/screens/main_screen.dart';
import 'package:practice/e_commerce/widgets/container_widget.dart';
import 'package:practice/e_commerce/widgets/textfield_widget.dart';

import '../color/app_color.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  TextEditingController _emailC = TextEditingController();
  TextEditingController _passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFieldWidget('Email', Icons.email, _emailC.toString()),
          TextFieldWidget('Password', Icons.lock, _passC.toString()),
          TextFieldWidget('Confirm Password', Icons.lock, _passC.toString()),
          SizedBox(height: 20),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> MainScreen()));
            },
            child: ContainerWidget('Sign Up',
          )),
          SizedBox(height: 30),
          TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Already have an account? login",
                style: TextStyle(
                    fontSize: 16,
                    //fontWeight: FontWeight.bold,
                    color: AppC.blackC),
              )),
          SizedBox(height: 30),
          TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MainScreen()));
              },
              child: Text(
                "Continue without account",
                style: TextStyle(
                    fontSize: 16,
                    //fontWeight: FontWeight.bold,
                    color: AppC.blackC),
              )),
        ],
      ),
    );
  }
}
