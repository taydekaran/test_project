// import 'package:flutter/material.dart';
//
// import 'Recipe Model/RecipeListScreen.dart';
// import 'RecipeListScreen.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: bmi(),
//     );
//   }
// }
//
// class CounterPage extends StatefulWidget {
//   @override
//   State<CounterPage> createState() => _CounterPageState();
// }
//
// class _CounterPageState extends State<CounterPage> {
//   int count = 0;
//   int neg = 0;// state variable
//
//   void increaseCount() {
//     setState(() {
//       count++;
//     });
//   }
//   void negetiveCount(){
//     setState(() {
//       count--;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Counter App")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               count.toString(),
//               style: TextStyle(fontSize: 40),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: increaseCount,
//               child: Text("+"),
//             ),
//             SizedBox(height: 40),
//             ElevatedButton(
//                 onPressed: negetiveCount,
//                 child: Text("-"))
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
