import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/e_commerce/screens/signup_screen.dart';
import 'package:practice/e_commerce/widgets/container_widget.dart';
import '../widgets/textfield_widget.dart';
import 'main_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController _emailC = TextEditingController();
  final TextEditingController _passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppC.whiteC,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/e/freed.png',
            fit: BoxFit.cover,
          ),
          TextFieldWidget(
            'Email',
            Icons.email,
            _emailC.toString(),
          ),
          TextFieldWidget(
            'Password',
            Icons.lock,
            _passC.toString(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => MainScreen()));
              },
              child: ContainerWidget('Login')),
          //SizedBox(height: 30),
          TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SignupScreen()));
              },
              child: Text(
                "Don't have an account? Sign Up",
                style: TextStyle(
                    fontSize: 16,
                    // fontWeight: FontWeight.bold,
                    color: AppC.blackC),
              )),
          //  SizedBox(height: 30),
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
