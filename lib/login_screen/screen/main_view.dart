import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:practice/login_screen/screen/new_screen.dart';

class MainView extends StatefulWidget {
   MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  final TextEditingController _emailC= TextEditingController();

  final TextEditingController _passC= TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String? email, pass;

  //I forgot to validate the state
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppC.blueC,
        centerTitle: true,
        title: Text('Login Screen Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height:height * .2,
              width: width * .8,
              decoration: BoxDecoration(
               // color: Colors.black,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/login.png')
                )
              ),
            ),
            Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailC,
                      //design it according to the requirements
                      decoration: InputDecoration(
                        hintText: 'Enter Your Email',
                        filled: true,
                        prefixIcon: Icon(Icons.email, color: AppC.blueC,),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                        ),
                      ),
                      onChanged: (value){
                        email = value;
                      },
                      validator: (value){
                        if(value!.isEmpty){
                          return 'Please Enter Email';
                        } else if(value!.contains('@')){
                          return 'Please enter a valid email';
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: _passC,
                     // obscureText: true,
                      //design it according to the requirements
                      decoration: InputDecoration(
                        hintText: 'Enter Your Password',
                        filled: true,
                        prefixIcon: Icon(Icons.lock, color: AppC.blueC,),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                        ),
                      ),
                      onChanged: (value){
                        pass = value;
                      },
                      validator: (value){
                        if(value!.length < 6){
                          return 'Please Enter 6 digit password';
                        }
                      },
                    ),
                    const SizedBox(height: 20,),
                    InkWell(
                      onTap: (){
                       if(_formKey.currentState!.validate()){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>NewScreen()));
                       }
                      },
                      child: Container(
                        height: height *.06,
                        width: width * .9,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppC.blueC
                        ),
                        child: Center(
                          child: Text('Login', style: TextStyle(fontSize: 20, color: AppC.whiteC),),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      )
    );
  }
}
