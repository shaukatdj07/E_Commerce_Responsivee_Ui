import 'package:flutter/material.dart';

class Food extends StatelessWidget {
  const Food({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: ListView.builder(
            itemCount: 2,
            itemBuilder: (context, index){
            return  Column(
                children: [
                  Text('Featured Partners'),
                  SizedBox(height: 30),
                  Container(
                    height: height * .2,
                    width: width * .2,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/piz.jpg'),
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 100),
                    child: Text(
                      "McDonald's",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Text('Rs . Chinese . American . Desi food'),
                  Text('4.3 ⭐ 200+ Ratings ⌚ 25 Min . 💲 Free'),
                  SizedBox(height: 10),
                  Container(
                    height: height * .2,
                    width: width * .2,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/ch.jpg'),
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 100),
                    child: Text(
                      "McDonald's",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Text('Rs . Chinese . American . Desi food'),
                  Text('4.3 ⭐ 200+ Ratings ⌚ 25 Min . 💲 Free'),
                  SizedBox(height: 10),
                  Container(
                    height: height * .2,
                    width: width * .2,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/bur.jpg'),
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 100),
                    child: Text(
                      "McDonald's",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Text('Rs . Chinese . American . Desi food'),
                  Text('4.3 ⭐ 200+ Ratings ⌚ 25 Min . 💲 Free'),
                ],
              );
            },
          ),
        )
      ),
    );
  }
}
