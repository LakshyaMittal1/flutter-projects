import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ExampleTwo extends StatefulWidget {
  const ExampleTwo({Key? key}) : super(key: key);

  @override
  _ExampleTwoState createState() => _ExampleTwoState();
}

/* class _ExampleTwoState extends State<ExampleTwo> {
  List<Photos> photosList = [];

  Future<List<Photos>> getPhotos() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/photos'),
    );

    List data = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      for (Map<String, dynamic> JsonMap in data) {
        Photos photos = Photos(title: JsonMap['title'], url: JsonMap['url']);
        photosList.add(photos);
      }
      return photosList;
    } else {
      return photosList; // else return empty list
    }
  } */

  class _ExampleTwoState extends State<ExampleTwo> {
    List<Photos> photosList = [];

    Future<List<Photos>> getPhotos() async {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/docs/image'),
      );

      List data = jsonDecode(response.body.toString());

      if(response.statusCode == 200) {
        for (Map<String, dynamic> JsonMap in data) {
          Photos photo = Photos(title: JsonMap['title'], url: JsonMap['url']);
          photosList.add(photo);
        }
        return photosList;
      } else {
        return photosList;
      }
    }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Api Course')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getPhotos(),
              builder: (context, snapshot) {
                return ListView.builder(
                  itemCount: photosList.length,
                  itemBuilder: (context, index) {
                    return ListTile(title: Text('Lakshya Mittal'));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Our Photos model
class Photos {
  String? title, url;
  Photos({required this.title, required this.url});
}
