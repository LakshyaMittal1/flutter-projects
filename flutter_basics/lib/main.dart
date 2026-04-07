// import 'dart:ui_web';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // removing the debug banner
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.blue,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          appBarTheme: AppBarTheme(color: Colors.orange.shade700),
          textTheme: TextTheme(
            displayLarge: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            titleMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          )),

      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isPasswordVisible = false;

  var emailText_controller =
      TextEditingController(); // to get the user values entered in the email text field
  var passText_controller =
      TextEditingController(); // to get the user values entered in the password text field

  @override
  Widget build(BuildContext context) {
    var arrNames = [
      'Lakshya',
      'Darshan',
      'Papa',
      'Mummy',
      'Siddharth',
      'hello',
      'chalo'
    ];

    var arrColors = [
      Colors.red,
      Colors.grey,
      Colors.blue,
      Colors.pink,
      Colors.green,
      Colors.purpleAccent,
      Colors.brown,
    ];

    // var emailText_controller =
    //     TextEditingController(); // to get the user values entered in the email text field
    // var passText_controller =
    //     TextEditingController(); // to get the user values entered in the password text field

    // bool _isPasswordVisible = false; // Initially the password is hidden

    // put outside the build method (otherwise it's value will reset everytime the UI rebuilds and it will not retain it's value)

    var img_arr = ['assets/images/my_photo.jpg', 'assets/images/image.png'];

    // adb connect  192.168.57.222:5555 // phone
    // adb connect 192.168.57.76:42675 // tablet

    return Scaffold(
      appBar: AppBar(
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        // title: Text(widget.title, style: TextStyle(color: Colors.white, fontFamily: 'my_font_family', fontWeight: FontWeight.bold, fontSize: 40),),
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),

      // body: Center(
      //   child: Container(
      //     width: 100,
      //     height: 100,
      //     // color: Colors.amber.shade300,
      //     child: Text("Hello World"),
      //   ),
      // ),
      //
      // text, container, center...

      // shortcut to wrap anything (ctrl + shift + R) for Android Studio, (Alt + z for VS Code)

      /* body: Center(
        child: Container(
          width: 300,
          height: 300,
          color: Colors.blue,
          child: Center(
            child: Text(
              "Hello Flutter Devs",
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.blue),
            ),
          ),
        ),
      ), */

//--------------------------------------------------------------------------//
      /* Buttons */

      /* body: TextButton(
        child: Text("Click Here"),
        onPressed: () {
          print("Text Button Tapped!");
        },
        onLongPress: () {
          print("Long press is done");
        },
      ), */

      /* body: ElevatedButton(
        child: Text("Elevated Button"),
        onPressed: () {
          print('elevated button pressed');
        },
        onLongPress: () {
          print("long pressed!!");
        },
      ),
 */

// hot reload (in editor) :- ctrl + s
// hot reload (in terminal - when terminal is running) :- press r

      /* body: OutlinedButton(
        child: Text("Outlined Button"),
        onPressed: () {
          print("Outlined Button Pressed one time!");
        },
        onLongPress: () {
          print("Outlined Button is Long Pressed!!");
        },
      ), */

      // -------------------------------------------------------------------------------------

      // create a separate directory named "assets" that will contain all the images, font styles, audio, video etc
      // and also update pubspec.yaml file -> then do pub get

      // Add Images (for convenience, create a separate directory/folder for images only in assets directory)

      /* body: Center(
          child: Container(
              width: 3000,
              height: 2000,
              child: Image.asset('assets/images/My_Photo.jpg'))), */

      /* body: Container(
        width: 300,
        height: 300,
        color: Colors.blue,
        child: Row(
          // mention for Row or Column

          mainAxisAlignment:
              MainAxisAlignment.start, // spaceEvenly, spaceAround
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            //  <Text> mentioned before [ means this is for text datas only (by default any widget if not mentioned explictly)
            Text("A", style: TextStyle(fontSize: 25)),
            Text("B", style: TextStyle(fontSize: 25)),
            Text("C", style: TextStyle(fontSize: 25)),
            Text("D", style: TextStyle(fontSize: 25)),
            Text("E", style: TextStyle(fontSize: 25)),

            ElevatedButton(
                onPressed: () {
                  print("elevated button clicked once");
                },
                onLongPress: () {
                  print("elevated button long pressed");
                },
                child: Text('Click'))
          ],
        ),
      ), */

      /* body: Container(

        // height: 300,
        // width: 300,
        color: Colors.amberAccent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment:
              CrossAxisAlignment.stretch, // stretch the stretchable widget

          children: <Widget>[
            // by default --> <Widget>

            //taking row widget in column widget
            Container(
              width: 70,
              height: 70,
              color: Colors.greenAccent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "c1",
                        style: TextStyle(fontSize: 10),
                      ),
                      Text(
                        "c2",
                        style: TextStyle(fontSize: 10),
                      ),
                      Text(
                        "c3",
                        style: TextStyle(fontSize: 10),
                      ),
                      Text(
                        "c4",
                        style: TextStyle(fontSize: 10),
                      ),
                      Text(
                        "c5",
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  Text(
                    'P',
                    style: TextStyle(fontSize: 25),
                  ),
                  Text(
                    'Y',
                    style: TextStyle(fontSize: 25),
                  ),
                  Text(
                    'Q',
                    style: TextStyle(fontSize: 25),
                  ),
                  Text(
                    'R',
                    style: TextStyle(fontSize: 25),
                  ),
                  Text(
                    'S',
                    style: TextStyle(fontSize: 25),
                  ),
                ],
              ),
            ),

            Text(
              "A",
              style: TextStyle(fontSize: 25),
            ),
            Text(
              "B",
              style: TextStyle(fontSize: 25),
            ),
            Text(
              "C",
              style: TextStyle(fontSize: 25),
            ),
            Text(
              "D",
              style: TextStyle(fontSize: 25),
            ),
            Text(
              "E",
              style: TextStyle(fontSize: 25),
            ),
            OutlinedButton(
                onPressed: () {
                  print("daba diya hai button !!");
                },
                onLongPress: () {
                  print("lamba daba diya re baba!!");
                },
                child: Text("daba de mujhe...!!"))
          ],
        ),
      ),

      */

      // inkwell (used to make any widget clickable)
      /* body: Center(
        child: InkWell(
          onTap: () {
            print("tapped on the container");
          },
          child: Container(
            height: 120,
            width: 500,
            color: Colors.amber,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 100,
                  width: 80,
                  color: Colors.blue,
                  child: Icon(Icons.star_border_purple500_outlined),
                ),
                Container(
                  height: 100,
                  width: 80,
                  color: Colors.blueGrey,
                  child: Icon(Icons.announcement_outlined),
                ),
                Container(
                  height: 100,
                  width: 80,
                  color: Colors.green,
                  child: Icon(Icons.search),
                ),
                InkWell(
                  onTap: () {
                    print("clicked the person option");
                  },
                  onDoubleTap: () {
                    print("double tapped on the person option");
                  },
                  onLongPress: () {
                    print("long pressed");
                  },
                  child: Container(
                    height: 100,
                    width: 80,
                    color: Colors.brown,
                    child: Icon(Icons.person_outline),
                  ),
                ),
              ],
            ),
          ),
        ),
      ), */

      // scrollview (use singlechildscrollview on the column/row widget that contains the children widget)
      /* body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                /* SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 11),
                    child: Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(right: 11),
                          height: 200,
                          width: 200,
                          color: Colors.green,
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 11),
                          height: 200,
                          width: 200,
                          color: Colors.orange,
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 11),
                          height: 200,
                          width: 200,
                          color: Colors.blue,
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          color: Colors.blueGrey,
                        ),
                      ],
                    ),
                  ),
                ), */
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  color: const Color.fromARGB(255, 255, 255, 255),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          decoration: BoxDecoration(
                              border: Border(
                                  right: BorderSide(
                                      color: Colors.white, width: 11))),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  height: 50,
                                  color: Colors.red,
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 5),
                                ),
                                Container(
                                    height: 50,
                                    color: Colors.blue,
                                    margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                                Container(
                                    height: 50,
                                    color: Colors.green,
                                    margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                                Container(
                                    height: 50,
                                    color: Colors.yellow,
                                    margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                                Container(
                                    height: 50,
                                    color: Colors.purple,
                                    margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                                Container(height: 50, color: Colors.pink),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Container(
                                height: 50,
                                color: Colors.red,
                                margin: EdgeInsets.fromLTRB(0, 0, 0, 5),
                              ),
                              Container(
                                  height: 50,
                                  color: Colors.blue,
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                              Container(
                                  height: 50,
                                  color: Colors.green,
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                              Container(
                                  height: 50,
                                  color: Colors.yellow,
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                              Container(
                                  height: 50,
                                  color: Colors.purple,
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 5)),
                              Container(height: 50, color: Colors.pink),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.blue,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.grey,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.green,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.orange,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.blue,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 11),
                  height: 200,
                  // width: 200,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ), */

      // listview :- to have a scrollable list of items (mast cheez hai ye!!)
      /* body: ListView(
        scrollDirection: Axis.horizontal, // vertical by default
        reverse: false, // to reverse the list (false by default)
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("One", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Two", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),),
          ),
          Padding( 
            padding: const EdgeInsets.all(8.0),
            child: Text("Three", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Four", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Five", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),),
          ),
        ],
      ), */

      /* body: ListView.builder(

      // Note :- ListView.builder is better than simple ListView as it saves the memory using memory recycler (dumps/destroyes non-visible part of the app when we scroll up or down) 

        itemBuilder: (context, index) {
          return Text(
            arrNames[index], // item to be shown
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
          );
        },
        itemCount: arrNames.length,
        reverse: false, // to reverse the list (false by default)
        itemExtent: 100,
        scrollDirection: Axis.horizontal,
      ), */

      /* body: ListView.separated(
          // used to make/put a separator between the widgets (like a divider between the names/items of the list)
          itemBuilder: (context, index) {
            return Text(
              arrNames[index],
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              height: 100,
              thickness: 4,
            );
          },
          itemCount: arrNames.length
      ), */

      /* body: ListView.separated(
          itemBuilder: (context, index) {
            return Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    arrNames[index],
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    arrNames[index],
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    arrNames[index],
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              height: 100,
              thickness: 2,
            );
          },
          itemCount: arrNames.length),
 */

      // decoration widget/function to decorate the container
      /* body: Container(
        width: double.infinity,
        height: double.infinity,
        // color: Colors.blue.shade500,
        color: Colors.amber.shade200,
        child: Center(
          child: Container(
            width: 150,
            height: 150,
            // color: Colors.blueGrey, // don't provide color outside the decoration if using decoration

            decoration: BoxDecoration(
              color: Colors.blueGrey,
              // borderRadius: BorderRadius.circular(11),
              // borderRadius: BorderRadius.only(
              //   topLeft: Radius.elliptical(15, 15),
              //   bottomRight: Radius.elliptical(15, 15)
              // ),
              // horizontal elliptical border if value of x is greater than y
              // vertical elliptical border if value of y is greater than x


              border: Border.all(
                width: 7,
                color: Colors.black
              ),

              boxShadow: [
                BoxShadow(
                  blurRadius: 51,
                  // spreadRadius: 11,
                  color: Colors.grey,
                )
              ],

              shape: BoxShape.circle, // you can't use this if you are using (borderRadius function) as using both will generate a conflict

              // Tip:- we can also make the shape of the container as circle by providing the half of the width as border-radius to the borderRadius function...

            ),
          ),
        ),
      ), */

      // Expanded widget (to expand/distribute things in ratio (and to deal with unnecessary space))

      /* body: Column( // u can try it on Row as well ( the expansion will depend on the main-axis alignment (horizontal or vertical))
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(    
              width: 50, // if u don't provide the width or height, the widget will take the screen's width/height
              height: 50,
              color: Colors.amber.shade200,
            ),
          ),

          Expanded(child: 
            Container(
              width: 50,
              height: 50,
              color: Colors.blue.shade200,
            ),
          ),

          Expanded(
            child: Container(
              width: 50,
              height: 50,
              color: Colors.green.shade200,
            ),
          ),
          Expanded(
            flex: 2, // to give the ratio to the widget
            child: Container(
              width: 50,
              height: 50,
              color: Colors.blueGrey,
            ),
          )
        ],
      ), */

      /*        Margin and Padding            */

      // Margin :- Margin is used when we want to differentiate between two different widgets (outer - spacing)

      // Padding : Padding is used when we want to differentiate between a widget that is inside the another widget (inner - spacing)

      /* body: Container(
        // width: 300,
        // height: 150,
        // color: Colors.orange.shade100,

        // don't give these width, height, color etc outside the decoration box/function, as they are conflicting

        margin: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.orange.shade100,
          border: Border.all(color: Colors.black, width: 2,),
          borderRadius: BorderRadius.circular(11),

        ),

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            children: [
              // Stroke text
              Text(
          'Outlined Text',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w100,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2
              ..color = Colors.black,
          ),
              ),
              // Fill text
              Text(
          'Outlined Text',
          style: TextStyle(
            fontSize: 40,
            // fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
              ),
            ],
          ),
        ),
      ), */

      /* body: ListView.separated(
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text('${index+1}'),
                title: Text(arrNames[index]),
                subtitle: Text('Number'),
                trailing: Icon(Icons.add),
              );
            },
            separatorBuilder: (context, index) {
              return (Divider(
                height: 20,
                color: Colors.black,
                thickness: 2,
              ));
            },
            itemCount: arrNames.length
        ) */

      /*          Circle Avatar       */

      /* body: Center(
          child: CircleAvatar(
            // child: Center(
              child: Container(
                width: 500,
                height: 500,
                // color: Colors.amber,
                decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(child: Container(width: 50, height: 70, child: Image.asset('assets/images/my_photo.jpg', ))),
                    Text("lakshya")
                  ],
                ),
              ),
        
            // foregroundImage: AssetImage('assets/images/my_photo.jpg'),
            // radius: 21,

            // backgroundImage: AssetImage('assets/images/image.png'), // always use forward slashes in asset path (/), not back-slashes (\) (wasted a lot of time in this... :( )
            // radius: 250,
            // backgroundColor: Colors.blue.shade100,
            // minRadius: 100, 
            maxRadius: 55,
            //  child: Text("ladka", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),),

        ),
        )
 */

      /* body: Container(
        color: Colors.grey,
        child: Center(
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
        
            children: [
        
              /* Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  shape: BoxShape.circle,
              
                  image: DecorationImage(
                    image: AssetImage('assets/images/my_photo.jpg'),
                    fit: BoxFit.fill
                  )
                ),
                
                // child: Image(image: AssetImage('assets/images/my_photo.jpg'), fit: ,),
                
                
              ), */
        
              Stack(
                alignment: Alignment(0, 0),
                children: [
        
                  
                    Container(
                      height: 255,
                      width: 255,
                    
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.orange.shade400
                        
                      ),
                    ),
                  
        
                  
                    Container(
                      height: 245,
                      width: 245,
                    
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/my_photo.jpg'),
                          fit: BoxFit.fill
                        )
                        
                      ),
                    
                      // child: Image.asset('assets/images/my_photo.jpg'),
                    
                      
                    ),
                  
                ],
              ),
        
        
            Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              alignment: Alignment(0, 0),
              children: [
                // Stroke text
                Text(
            'Lakshya Mittal',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w100,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3
                ..color = Colors.black,
            ),
                ),
                // Fill text
                Text(
            'Lakshya Mittal',
            style: TextStyle(
              fontSize: 40,
              // fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
                ),
              ],
            ),
          ),
              
            ],
          ),
         ),
      ),

       */

      /*  body: ListView.separated(
          reverse: false,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 25,
                // child: Container(
                //   child: Image.asset(img_arr[index]),
                // ),

                backgroundImage: AssetImage(img_arr[index]),
              ),
              title: Text(arrNames[index], style: TextStyle(fontFamily: 'my_font_family', fontSize: 30, fontWeight: FontWeight.bold),),
              subtitle: Text("Mittal", style: TextStyle(fontFamily: 'my_font_family', fontSize: 18, fontWeight: FontWeight.bold),),
              trailing: OutlinedButton.icon(
                onPressed: () {
                  print("${arrNames[index]} is added as friend!!");
                },
                label: Text("Add Friend", style: TextStyle(fontFamily: 'my_font_family', fontSize: 21, fontWeight: FontWeight.bold),),
                icon: Icon(Icons.add), // add (add icon)
              ),
            );
          },
          separatorBuilder: (context, index) {
            return Divider(
              color: Colors.black,
              thickness: 2,
            );
          },
          itemCount: img_arr.length), */

// ------------------------------------------------------------------------------------------------------
      // Custom fonts (copy the ttf file of the font from google fonts and put it in the assets/fonts folder, and then update the pubspec.yaml file accordingly, restart the app if needed)

      /* body: Center(
            child: Text("Hello", style: TextStyle(fontFamily: 'my_font_family', fontSize: 100, fontWeight: FontWeight.bold),),
          ), */

// ------------------------------------------------------------------------------------------------------
      // Theme and Styles (to handle redundancy when multiple widgets use the same theme (like text style, size, color etc.)) --> also used in widget build method abo

      // used in Widget build method (see above)

      /* body: Column(
          children: [
            Text('Text 1', style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.orange),),
            Text('Text 2', style: Theme.of(context).textTheme.titleMedium),
            Text('Text 3', style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.green)),
            Text('Text 4', style: Theme.of(context).textTheme.titleMedium),
          ],
          // you can also create a different package/dart file that will consist of different custom font/textStyle functions that you can call and use here
        ), */

// ---------------------------- CARD Widget ----------------------------------------------------------------

      /* body: Center(
          child: Card(
            elevation:2.3,
            // shadowColor:Colors.orange,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Hello World!', style: TextStyle())
            )
          ),
        ), */

// ---------------------- Adding Text Input ----------------------------------------------------------------
      // made a simple login page

      /* body: Center(
          child: Container(
              width: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // e-mail
                  TextField(
                      // keyboardType: TextInputType.phone, // will open the numeric keypad when the text-field is tapped
                      controller: emailText_controller,
                      enabled:
                          true, // whether the current text-field is to be enabled to user to give input or not

                      decoration: InputDecoration(
                        hintText:
                            "Enter Mail", // this text will be a hint in the text-field for the user and will disappear when some input is given

                        border: OutlineInputBorder(
                            // how the text field should normally look like (when it is not in focus/not tapped)
                            /*
                            This is the default border applied to the TextField.

                            It is used when no specific state (enabled, focused, or disabled) is applied.

                            If enabledBorder, focusedBorder, and disabledBorder are not provided, Flutter uses this border.
                            
                            */
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(
                              color: Colors.deepOrange,
                              width: 21,
                            )),
                        focusedBorder: OutlineInputBorder(
                            // how the text field should look like when it is tapped/focussed
                            borderRadius: BorderRadius.circular(21),
                            borderSide:
                                BorderSide(color: Colors.deepOrange, width: 3)),
                        enabledBorder: OutlineInputBorder(
                            // how the text-field should look like when it is enabled (enabledBorder attribute/function seems similar to normal border decoration provided to simple text-field)

                            /*
                    This (enabled border) border is applied only when the TextField is enabled and not focused (not tapped).
                    
                    If enabledBorder is not provided, then the default border is used.
                    
                      */

                            borderRadius: BorderRadius.circular(11),
                            borderSide:
                                BorderSide(color: Colors.blueAccent, width: 3)),
                        disabledBorder: OutlineInputBorder(
                            // how the text-field should look like when it is disabled (enabled = false)
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(
                                // color: Colors.blueAccent,
                                width: 3)),
                        // prefixText: "Username", // this text will be visible when the text-field is tapped and is not removable by the user (don't use prefix-text and hint together)
                        // suffixIcon: IconButton(
                        //   // clickable icon
                        //   icon: Icon(
                        //     Icons.remove_red_eye_outlined,
                        //     color: Colors.blue,
                        //   ),
                        //   onPressed: () {},
                        // ),

                        prefixIcon: Icon(
                          Icons.email,
                          color: Colors.orange,
                        ),
                      )),

                  Container(
                    height: 11,
                  ),

                  // password textfield with visibility toggle
                  TextField(
                      obscureText: !_isPasswordVisible,
                      obscuringCharacter: '*',
                      controller: passText_controller,
                      decoration: InputDecoration(
                          hintText: "Enter Password",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)),
                          prefixIcon: Icon(Icons.key),
                          suffixIcon: IconButton(
                            icon: Icon(_isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ))),

                  // to get the email and pass from the textfield as the user clicks this butoon
                  OutlinedButton(
                    onPressed: () {
                      var uEmail = emailText_controller.text.toString();
                      var uPass = passText_controller.text;

                      print("Email: $uEmail, Password: $uPass");
                    },
                    child: Text('Login'),
                  )
                ],
              ))), */

// ---------------------- getting the current date and time (DateTime.now()) ----------------------------------------------------------------
      /* body: Center(
        child: Container(
          width: 200,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Card(
                elevation: 5,
                // color: Colors.blueGrey,
                surfaceTintColor: Colors.blue,
                
                // child: Text('Current Time: ${DateTime.now()}', style: TextStyle(fontSize: 25))

                // or (we can also use DateFormat())
                child: Text('Current Time: ${DateFormat("jms").format(DateTime.now())}', style: TextStyle(fontSize: 25),),

              ),
                

              // SizedBox(height: 11,),
              
              OutlinedButton(
                
                child: Text('Current Time'),
                onPressed: () {
                  setState(() {
                    
                  });
                },
              )
            ],
          ),
        ),
      ),
 */

// ---------------------- showing a date-picker/time-picker ----------------------------------------------------------------
      /* body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Select Date",
              style: TextStyle(fontSize: 25),
            ),
            ElevatedButton(
                onPressed: ()  async {
                  DateTime? datePicked = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1800),
                      lastDate: DateTime(2025));

                  if (datePicked != null) {
                    print(
                        "Date selected: ${datePicked.day}:${datePicked.month}:${datePicked.year}");
                  }
                },
                child: Text("Show")),
            ElevatedButton(
                onPressed: () async {
                  TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                      initialEntryMode: TimePickerEntryMode.input);

                  if (pickedTime != null) {
                    var hr = pickedTime.hour; // returns in 24 hour format (i am converting it in 12 hour format with am/pm )
                    // var am_pm = "AM";
                    if (pickedTime.hour > 12) {
                      hr = pickedTime.hour - 12;
                      // am_pm = "PM";
                    }
                    var am_pm = pickedTime.hour > 12 ? "PM" : "AM";
                    print('Time selected: $hr:${pickedTime.minute} $am_pm');
                  }
                },
                child: Text('Select Time'))
          ],
        ),
      ),
 */
// ---------------------- grid-view layout ----------------------------------------------------------------

      /* body: Container(

        decoration: BoxDecoration(
          border: Border.all(color: Colors.black)
        ),
        
        // width: 200,
        // height: 500,

        child: Column(
          children: [
            Container(
              height: 200,
              child: GridView.count(crossAxisCount: 3, // defines how amny columns ?
                crossAxisSpacing: 5, // horizontal spacing between children
                mainAxisSpacing: 10, // vertical spacing
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.amber,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.orange,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.black,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.blue,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.brown,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.cyanAccent,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.grey,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.lightGreenAccent,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.amber,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.orange,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.black,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.blue,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.brown,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.cyanAccent,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.grey,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage("assets/images/my_photo.jpg"), fit: BoxFit.cover)),),
                  ),
                 
                ],
              ),
            ),

            // SizedBox(height: 100,),

            Container(
              height: 100,
              child: GridView.extent(

                maxCrossAxisExtent: 50,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
                children: [
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  Container(color: Colors.amber,),
                  
                ],
              ),



            )
          ],
        ),
      ), */

      body: GridView.builder(
  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 100, // Each item will be at most 100px wide
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
  ),
  itemCount: 20,
  itemBuilder: (context, index) {
    return Container(
      color: Colors.green,
      child: Center(child: Text("Item $index")),
    );
  },
)

    );
  }
}




/* import 'dart:async';
import 'package:flutter/material.dart';

  void main() {
    runApp(MyApp());
  }

  class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyHomePage(),
      );
    }
  }

  class MyHomePage extends StatefulWidget {
    @override
    _MyHomePageState createState() => _MyHomePageState();
  }

  class _MyHomePageState extends State<MyHomePage> {
    Color borderColor = Colors.orange.shade400;

    @override
    void initState() {
      super.initState();
      Timer.periodic(Duration(seconds: 2), (timer) {
        setState(() {
          borderColor = borderColor == Colors.orange.shade400 ? Colors.red : Colors.orange.shade400;
        });
      });
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 5, end: 10),
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                    builder: (context, borderWidth, child) {
                      return Container(
                        height: 255,
                        width: 255,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: borderColor, width: borderWidth),
                        ),
                      );
                    },
                  ),
                  Container(
                    height: 250,
                    width: 250,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black),
                      color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage('assets/images/my_photo.jpg'),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Stack(
                children: [
                  Text(
                    'Lakshya',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w100,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 2
                        ..color = Colors.black,
                    ),
                  ),
                  Text(
                    'Lakshya',
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
  }
  */

/* import 'package:flutter/material.dart';

  void main() {
    runApp(MyApp());
  }

  class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        home: MyHomePage(),
      );
    }
  }

  class MyHomePage extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return Scaffold( // Provides a page structure
        appBar: AppBar(title: Text("Scaffold Example")), // Top Bar
        body: Center(child: Text("Hello, Flutter!")), // Main content
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ), // Floating button
      );
    }
  }
 */

/* import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: LoginScreen(),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController passTextController = TextEditingController();
  bool _isPasswordVisible = false; // Initially hidden

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Email TextField
            TextField(
              controller: emailTextController,
              decoration: InputDecoration(
                hintText: "Enter Mail",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                prefixIcon: Icon(Icons.email, color: Colors.orange),
              ),
            ),

            SizedBox(height: 11),

            // Password TextField with Toggle Button
            TextField(
              controller: passTextController,
              obscureText: !_isPasswordVisible, // Toggle password visibility
              obscuringCharacter: '*',
              decoration: InputDecoration(
                hintText: "Enter Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                prefixIcon: Icon(Icons.key),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off, // Toggle icon
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible; // Toggle state
                    });
                  },
                ),
              ),
            ),

            SizedBox(height: 11),

            // Login Button
            OutlinedButton(
              onPressed: () {
                var uEmail = emailTextController.text.trim();
                var uPass = passTextController.text.trim();
                print("Email: $uEmail, Password: $uPass");
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
 */

/* import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PhotoGridScreen(),
    );
  }
}

class PhotoGridScreen extends StatefulWidget {
  @override
  _PhotoGridScreenState createState() => _PhotoGridScreenState();
}

class _PhotoGridScreenState extends State<PhotoGridScreen> {
  List photos = [];

  @override
  void initState() {
    super.initState();
    fetchPhotos();
  }

  Future<void> fetchPhotos() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/photos?_limit=20'));
    
    if (response.statusCode == 200) {
      setState(() {
        photos = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to load photos');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Photo Grid')),
      body: photos.isEmpty
          ? Center(child: CircularProgressIndicator()) // Loading indicator
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 3 columns
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: photos.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          photos[index]['thumbnailUrl'], 
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(4),
                        child: Text(
                          photos[index]['title'],
                          style: TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
 */