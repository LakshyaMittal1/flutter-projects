import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:apitutorials/models/posts_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List to hold posts from the internet; initially empty
  List<PostsModel> postList = [];

  // Function to fetch/get posts from the internet
  // It's async because it will wait for the HTTP response
  Future<List<PostsModel>> getPostApi() async {
    // Sending a GET request to the API endpoint
    final response = await http.get(
      // Uri.parse is used to safely create a URI object from a string URL
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );

    // Decoding the raw JSON response (which is a string) into a Dart List of Maps
    var data = jsonDecode(response.body.toString()); // .toString() is optional here as the response already is in the form of the String

    // Checking if the response code is 200, which means "OK" / success
    if (response.statusCode == 200) {
      // Looping through each item (Map/JSON) in the list 'data'
      for (Map<String, dynamic> map in data) {
        // Converting the Json map to PostsModel object to add it in the postList
        PostsModel PostsModel_object = PostsModel.fromJson(map);

        // Now adding the converted object into the postList list (that will now contain all the Posts data in Dart format from Json)
        postList.add(PostsModel_object);
      }
      // Finally returning the postList (List<PostsModel>)
      return postList;
    } else { // else return the empty/non-filled postList
      return postList;
    }
  }


  // This function builds the actual UI of the screen
  @override
  Widget build(BuildContext context) {
    // Retruns a Scaffold, which provides basic structure: app bar, body, etc. 
    return Scaffold(
      // AppBar at the top of the screen with a title
      appBar: AppBar(title: Text('API Course')),

      // Body of the screen
      body: Column(

        // Children is a list of widgets arranged vertically
        children: [

          // Expanded means this widget will take all remaining vertical space
          Expanded(

            // FutureBuilder waits for a Future (like our API call) and rebuilds UI when data is ready
            child: FutureBuilder(
              // The future we are waiting on is getPostApi()
              future: getPostApi(),

              // This is the builder function that decides what to show based on the current state of the Future
              builder: (context, snapshot) {

                // If there's no data yet (i.e. still loading), show "Loading"
                if (!snapshot.hasData) {
                  return Text('Loading');
                } else {
                  // If data is available, show it in a scrollable list 
                  return ListView.builder(
                    // Set how many items the list should show
                    itemCount: postList.length,
                    // itemBuilder builds each item of the list one-by-one
                    itemBuilder: (context, index) {
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text(postList[index].title.toString())],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
