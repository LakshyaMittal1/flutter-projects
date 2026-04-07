import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ExampleThree extends StatefulWidget {
  const ExampleThree({Key? key}) : super(key: key);

  @override
  State<ExampleThree> createState() => _ExampleThreeState();
}

class _ExampleThreeState extends State<ExampleThree> {
  // List<UserModel> userList = [];

  Future<List<UserModel>> getUserApi() async {
    List<UserModel> userList = [];

    final response = await http.get(
      Uri.parse(
        "https://jsonplaceholder.typicode.com/users",
      ), // async keyword is used when the response is fetched from somewhere (like internet) and it may take some time
    );

    var data = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      for (Map<String, dynamic> jsonMap in data) {
        UserModel userModel_current_object = UserModel.fromJson(jsonMap);
        userList.add(userModel_current_object);
      }
      return userList;
    } else {
      return userList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('API Course')),
      body: Column(children: [

        ]
      ),
    );
  }
}

// UserModel

class UserModel {
  int? id;
  String? name;
  String? username;
  String? email;
  Address? address;
  String? phone;
  String? website;
  Company? company;

  // Constructor
  UserModel({
    this.id,
    this.name,
    this.username,
    this.email,
    this.address,
    this.phone,
    this.website,
    this.company,
  });

  // implement fromJson
  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    address =
        json['address'] != null ? new Address.fromJson(json['address']) : null;
    phone = json['phone'];
    website = json['webdsite'];
    company =
        json['company'] != null ? new Company.fromJson(json['company']) : null;
  }

  // Implement toJson method
}

class Address {
  String? street;
  String? suite;
  String? city;
  String? zipcode;
  Geo? geo;

  Address({this.street, this.suite, this.city, this.zipcode, this.geo});

  // Implment fromJson method

  Address.fromJson(Map<String, dynamic> json) {
    street = json['street'];
    suite = json['suite'];
    city = json['city'];
    zipcode = json['zipcode'];
    geo = json['geo'] != null ? new Geo.fromJson(json['geo']) : null;
  }

  // Implement toJson method
}

class Company {
  String? name;
  String? catchPhrase;
  String? bs;

  // Constructor
  Company({this.name, this.catchPhrase, this.bs});

  // Implement fromJson method
  Company.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    catchPhrase = json['catchPhrase'];
    bs = json['bs'];
  }

  // Implement toJson method
}

class Geo {
  String? lat;
  String? lng;

  // Constructor
  Geo({this.lat, this.lng});

  // Implement fromJson method
  Geo.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  // Implement toJson method
}


// fromJson method is used when we want to convert and store the json parameters in Dart class