//Check if a triangle is valid
// Find quadratic equation roots using conditions.
// Check whether a number is prime.
// Create a menu-based program using switch case

//Day 3: Dart Control Flow & Functions
// import 'dart:io';
//
// void main() {
//   print("Enter side a:");
//   int a = int.parse(stdin.readLineSync()!);
//
//   print("Enter side b:");
//   int b = int.parse(stdin.readLineSync()!);
//
//   print("Enter side c:");
//   int c = int.parse(stdin.readLineSync()!);
//
//   if (a + b > c && a + c > b && b + c > a) {
//     print("Triangle is VALID");
//   } else {
//     print("Triangle is NOT valid");
//   }
// }

// Find quadratic equation roots using conditions.
// import 'dart:io';
// import 'dart:math';
//
// void main() {
//   print("Enter value of a:");
//   double a = double.parse(stdin.readLineSync()!);
//
//   print("Enter value of b:");
//   double b = double.parse(stdin.readLineSync()!);
//
//   print("Enter value of c:");
//   double c = double.parse(stdin.readLineSync()!);
//
//   double d = b * b - 4 * a * c;
//
//   if (d > 0) {
//     double x1 = (-b + sqrt(d)) / (2 * a);
//     double x2 = (-b - sqrt(d)) / (2 * a);
//     print("Two real roots:");
//     print("x1 = $x1");
//     print("x2 = $x2");
//   }
//   else if (d == 0) {
//     double x = -b / (2 * a);
//     print("One real root:");
//     print("x = $x");
//   }
//   else {
//     print("No real roots (imaginary roots)");
//   }
// }

// Check whether a number is prime
// import 'dart:io';
// import 'dart:math';
//
// void main() {
//   print("Enter a number:");
//   int num = int.parse(stdin.readLineSync()!);
//
//   if (num <= 1) {
//     print("Not a prime number");
//     return;
//   }
//
//   bool isPrime = true;
//
//   for (int i = 2; i <= sqrt(num); i++) {
//     if (num % i == 0) {
//       isPrime = false;
//       break;
//     }
//   }
//
//   if (isPrime) {
//     print("$num is a prime number");
//   } else {
//     print("$num is NOT a prime number");
//   }
// }

// Create a menu-based program using switch case
import 'dart:io';

void main() {
  print("===== MENU =====");
  print("1. Addition");
  print("2. Subtraction");
  print("3. Multiplication");
  print("4. Division");
  print("Enter your choice:");

  int choice = int.parse(stdin.readLineSync()!);

  print("Enter first number:");
  int a = int.parse(stdin.readLineSync()!);

  print("Enter second number:");
  int b = int.parse(stdin.readLineSync()!);

  switch (choice) {
    case 1:
      print("Addition = ${a + b}");
      break;

    case 2:
      print("Subtraction = ${a - b}");
      break;

    case 3:
      print("Multiplication = ${a * b}");
      break;

    case 4:
      if (b != 0) {
        print("Division = ${a / b}");
      } else {
        print("Cannot divide by zero");
      }
      break;

    default:
      print("Invalid choice");
  }
}



