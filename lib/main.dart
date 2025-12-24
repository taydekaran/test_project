import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'RecipeCard.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Recipe App')),
        body: Center(
          child: RecipeCard(name: 'sanwich', time: '15min', imagePath: 'assets/foodimage.jpeg',),
        ),
      ),
    );
  }
}
