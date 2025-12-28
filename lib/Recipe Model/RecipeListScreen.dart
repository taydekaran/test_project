import 'package:flutter/material.dart';
import 'Recipe.dart';
import 'RecipeDetailScreen.dart';



class RecipeListScreen extends StatelessWidget {
  RecipeListScreen({super.key});

  final List<Recipe> recipes = List.generate(
    10,
        (index) => Recipe(
      title: "Recipe ${index + 1}",
      description: "This is a delicious recipe number ${index + 1}.",
      image: "assets/foodimage.jpeg",
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipes")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                recipes[index].image,
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(recipes[index].title),
              subtitle: const Text("Tap to view details"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RecipeDetailScreen(recipe: recipes[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
