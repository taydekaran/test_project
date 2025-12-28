// import 'package:flutter/material.dart';
//
// class RecipeListScreen extends StatelessWidget {
//   RecipeListScreen({super.key});
//
//   final List<Map<String, String>> recipes = List.generate(
//     10,
//         (index) => {
//       "title": "Recipe ${index + 1}",
//       "subtitle": "Delicious food item",
//       "image": "assets/foodimage.jpeg",
//     },
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Recipes"),
//       ),
//       body: ListView.builder(
//         itemCount: recipes.length,
//         itemBuilder: (context, index) {
//           return Card(
//             margin: const EdgeInsets.all(20),
//             elevation: 4,
//             child: ListTile(
//               leading: Image.asset(
//                 recipes[index]["image"]!,
//                 width: 60,
//                 height: 60,
//                 fit: BoxFit.cover,
//               ),
//               title: Text(
//                 recipes[index]["title"]!,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               subtitle: Text(recipes[index]["subtitle"]!),
//               trailing: const Icon(Icons.arrow_forward_ios),
//               onTap: () {
//                 print("Clicked ${recipes[index]["title"]}");
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
