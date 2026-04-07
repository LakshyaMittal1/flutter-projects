class PostsModel {
  // Defining 4 parameters in which we will save the data from the JSON body from the API
  int? userId;
  int? id;
  String? title;
  String? body;

  // Constructor (can be used to get data manually from the user like (PostsModel(userId: 1, id: 2, title: 'hi', body: 'namaste')))  (optional for now)
  PostsModel({this.userId, this.id, this.title, this.body});

  // This takes one post (as a Map from JSON), and fills the dart object
  PostsModel.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    id = json['id'];
    title = json['title'];
    body = json['body'];
  }

  // This is optional reverse - Dart->JSON (to send data back to server) (not using now, can ignore)
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['id'] = this.id;
    data['title'] = this.title;
    data['body'] = this.body;
    return data;
  }

  // OR
  /* Map<String, dynamic> toJson() { // you can name it toJson, toMap etc.
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  } */
}
