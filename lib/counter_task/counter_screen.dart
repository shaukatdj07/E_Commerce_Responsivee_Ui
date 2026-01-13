import 'package:flutter/material.dart';
import 'package:practice/counter_task/counter_provider.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:provider/provider.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    final provide = Provider.of<CounterProvider>(context, listen: false);

    print(build);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppC.blueC,
        centerTitle: true,
        title: Text('Counter Task'),
      ),
      body: Consumer<CounterProvider>(
        builder: (context, value, index){
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value.count.toString(),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(onPressed: (){
                    value.decrement();
                  },
                      icon: Icon(Icons.minimize, size: 40,)),


                  IconButton(onPressed: (){
                    value.reset();
                  }, icon: Icon(Icons.refresh, size: 40,)),


                  SizedBox(width: 20),


                  IconButton(onPressed: (){
                    value.increment();
                  }, icon: Icon(Icons.add, size: 40,)),
                ],
              )
            ],
          );
        },
      ),
    );
  }
}
