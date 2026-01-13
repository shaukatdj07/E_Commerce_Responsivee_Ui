import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:practice/e_commerce/color/app_color.dart';
import 'package:http/http.dart' as http;
import 'APIModel.dart';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {

  List<ApiModel> postList = [];

  Future<List<ApiModel>> getApi()async{
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    var data = jsonDecode(response.body.toString());
    if(response.statusCode == 200){
      for(Map<String, dynamic> i in data){
        postList.add(ApiModel.fromJson(i));
      }
      return postList;
    }else{
      throw Exception('Field to fetch data');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppC.blueC,
        centerTitle: true,
        title: Text('Api Task'),
      ),

      //Lets design it
      //i think it's enough
      body: FutureBuilder<List<ApiModel>>(
        future: getApi(),
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }else if(snapshot.hasError){
            return Center(child: Text('Field to fetch data'),);
          }else{
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context,index){
                return Card(
                  margin: EdgeInsets.all(12.0),
                  child: ListTile(
                    title: Text(snapshot.data![index].title.toString()),
                    subtitle: Text(snapshot.data![index].body.toString()),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
