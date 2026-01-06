// import 'package:flutter/material.dart';
// import 'dart:math';
//
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.lightTheme,
//       home: const AddRecipePage(),
//     );
//   }
// }
// class AppTheme {
//   static ThemeData lightTheme = ThemeData(
//     useMaterial3: true,
//
//     // Primary color scheme
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.deepOrange,
//     ),
//
//     // Font
//     fontFamily: 'Poppins',
//
//     // AppBar theme
//     appBarTheme: const AppBarTheme(
//       backgroundColor: Colors.deepOrange,
//       foregroundColor: Colors.white,
//       centerTitle: true,
//       titleTextStyle: TextStyle(
//         fontSize: 20,
//         fontWeight: FontWeight.bold,
//       ),
//     ),
//
//     // Elevated button theme
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.deepOrange,
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         padding: const EdgeInsets.symmetric(vertical: 14),
//       ),
//     ),
//
//     // Input fields theme
//     inputDecorationTheme: InputDecorationTheme(
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: Colors.deepOrange),
//       ),
//     ),
//
//     cardTheme: CardThemeData(
//       elevation: 4,
//       margin: const EdgeInsets.all(8),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//     ),
//
//
//
//     // Text theme
//     textTheme: const TextTheme(
//       titleLarge: TextStyle(fontWeight: FontWeight.bold),
//       bodyMedium: TextStyle(fontSize: 16),
//     ),
//   );
// }
// //////////////////////////////////////////////////////////////////
//
// class Calculator extends StatefulWidget {
//   const Calculator({super.key});
//
//   @override
//   State<Calculator> createState() => _CalculatorState();
// }
//
// class _CalculatorState extends State<Calculator> {
//   String display = "0";
//   String history = "";
//   double first = 0;
//   String operator = "";
//   bool isNewInput = false;
//
//   void press(String value) {
//     setState(() {
//       // CLEAR ALL
//       if (value == "C") {
//         display = "0";
//         history = "";
//         first = 0;
//         operator = "";
//         isNewInput = false;
//       }
//
//       // CLEAR ENTRY
//       else if (value == "CE") {
//         display = "0";
//       }
//
//       // BACKSPACE
//       else if (value == "⌫") {
//         if (display.length > 1) {
//           display = display.substring(0, display.length - 1);
//         } else {
//           display = "0";
//         }
//       }
//
//       // OPERATORS
//       else if ("+-×÷".contains(value)) {
//         first = double.parse(display);
//         operator = value;
//         history = "$display $operator";
//         isNewInput = true;
//       }
//
//       // EQUALS
//       else if (value == "=") {
//         double second = double.parse(display);
//         double result = 0;
//
//         if (operator == "+") result = first + second;
//         if (operator == "-") result = first - second;
//         if (operator == "×") result = first * second;
//         if (operator == "÷") result = first / second;
//
//         history = "$first $operator $second =";
//         display = result.toString();
//         isNewInput = true;
//       }
//
//       // PERCENT
//       else if (value == "%") {
//         display = (double.parse(display) / 100).toString();
//       }
//
//       // PLUS / MINUS
//       else if (value == "+/-") {
//         display = (double.parse(display) * -1).toString();
//       }
//
//       // SQUARE
//       else if (value == "x²") {
//         double v = double.parse(display);
//         display = (v * v).toString();
//       }
//
//       // SQUARE ROOT
//       else if (value == "√x") {
//         double v = double.parse(display);
//         display = sqrt(v).toString();
//       }
//
//       // RECIPROCAL
//       else if (value == "1/x") {
//         double v = double.parse(display);
//         display = (1 / v).toString();
//       }
//
//       // NUMBERS & DOT
//       else {
//         if (isNewInput) {
//           display = value;
//           isNewInput = false;
//         } else {
//           display = display == "0" ? value : display + value;
//         }
//       }
//     });
//   }
//
//   Widget btn(String text, {Color? color}) {
//     return ElevatedButton(
//       onPressed: () => press(text),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color ?? Colors.grey.shade200,
//         foregroundColor: Colors.black,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Text(text, style: const TextStyle(fontSize: 18)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Calculator")),
//       body: Column(
//         children: [
//           // DISPLAY
//           Container(
//             padding: const EdgeInsets.all(20),
//             alignment: Alignment.bottomRight,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   history,
//                   style: const TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//                 Text(
//                   display,
//                   style: const TextStyle(
//                     fontSize: 42,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // BUTTONS
//           Expanded(
//             child: GridView.count(
//               crossAxisCount: 4,
//               padding: const EdgeInsets.all(10),
//               mainAxisSpacing: 8,
//               crossAxisSpacing: 8,
//               children: [
//                 btn("%"), btn("CE"), btn("C"), btn("⌫"),
//                 btn("1/x"), btn("x²"), btn("√x"), btn("÷"),
//                 btn("7"), btn("8"), btn("9"), btn("×"),
//                 btn("4"), btn("5"), btn("6"), btn("-"),
//                 btn("1"), btn("2"), btn("3"), btn("+"),
//                 btn("+/-"), btn("0"), btn("."), btn("=", color: Colors.blue),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class AddRecipePage extends StatefulWidget {
//   const AddRecipePage({super.key});
//
//   @override
//   State<AddRecipePage> createState() => _AddRecipePageState();
// }
//
// class _AddRecipePageState extends State<AddRecipePage> {
//   // 1️⃣ Form Key
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//   // 2️⃣ Controllers
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController ingredientsController = TextEditingController();
//   final TextEditingController instructionsController = TextEditingController();
//
//   // 3️⃣ Submit Function
//   void submitForm() {
//     if (_formKey.currentState!.validate()) {
//       // All validations passed
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Recipe Added Successfully!")),
//       );
//
//       // Clear form
//       nameController.clear();
//       ingredientsController.clear();
//       instructionsController.clear();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Add Recipe")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               // Recipe Name
//               TextFormField(
//                 controller: nameController,
//                 decoration: const InputDecoration(
//                   labelText: "Recipe Name",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Please enter recipe name";
//                   }
//                   return null;
//                 },
//               ),
//
//               const SizedBox(height: 15),
//
//               // Ingredients
//               TextFormField(
//                 controller: ingredientsController,
//                 maxLines: 3,
//                 decoration: const InputDecoration(
//                   labelText: "Ingredients",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Please enter ingredients";
//                   }
//                   return null;
//                 },
//               ),
//
//               const SizedBox(height: 15),
//
//               // Instructions
//               TextFormField(
//                 controller: instructionsController,
//                 maxLines: 4,
//                 decoration: const InputDecoration(
//                   labelText: "Instructions",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Please enter instructions";
//                   }
//                   return null;
//                 },
//               ),
//
//               const SizedBox(height: 20),
//
//               // Submit Button
//               ElevatedButton(
//                 onPressed: submitForm,
//                 child: const Text("Add Recipe"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }