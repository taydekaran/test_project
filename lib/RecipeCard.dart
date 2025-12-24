import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String name;
  final String time;
  final String imagePath;

  const RecipeCard({
    super.key,
    required this.name,
    required this.time,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                'assets/foodimage.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),




          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Recipe Name
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 6),

                // Cooking Time
                Row(
                  children: [
                    Icon(Icons.timer, size: 18),
                    SizedBox(width: 5),
                    Text(time),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
