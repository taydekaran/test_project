import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class appbar extends StatefulWidget {
  const appbar({super.key});

  @override
  State<appbar> createState() => _appbarState();
}

class _appbarState extends State<appbar> {
  // @override
  // Widget build(BuildContext context) {
  // return Scaffold(
  // appBar: AppBar(title: Text("karan")),

  //   appBar: AppBar(
  //     title: Text("Recipe Book"),
  //     backgroundColor: Colors.deepOrange,
  //   ),

  // appBar: AppBar(
  //   title: Text("Recipe Book"),
  //   backgroundColor: Colors.deepOrange,
  //   centerTitle: true,
  // ),
  // appBar: AppBar(
  //   leading: Icon(Icons.menu),
  //   title: Text("Home"),
  // ),

  //   appBar: AppBar( leading: IconButton(
  //     icon: Icon(Icons.arrow_back),
  // onPressed: () {
  // Navigator.pop(context);
  // },
  // ),),

  // appBar: AppBar(
  //       title: Text("Recipes"),
  //       actions: [
  //         IconButton(
  //           icon: Icon(Icons.search),
  //           onPressed: () {},
  //         ),
  //         IconButton(
  //           icon: Icon(Icons.favorite),
  //           onPressed: () {},
  //         ),
  //       ],
  //
  // ),

  // appBar: AppBar(
  //   toolbarHeight: 100,
  //   title: Text("Tall AppBar"),
  //   backgroundColor: Colors.deepOrange,
  // ),
  // appBar: AppBar(
  //   backgroundColor: Colors.deepOrange,
  //   title: Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Center(child: Text("Recipe Book")),
  //        Text(
  //         "Home",
  //         style: TextStyle(fontSize: 12),
  //       ),
  //     ],
  //   ),
  // ),
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepOrange,
          title: Text("Categories"),
          bottom: TabBar(
            tabs: [
              // ColoredBox(color: Colors.orangeAccent),
              Tab(text: "Veg"),
              Tab(text: "Non-Veg"),
              Tab(text: "Dessert"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Text("Veg"),
            Text("Non-Veg"),
            Text("Dessert"),
          ],
        ),
      ),
    );
  }
}