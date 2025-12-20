// void main() {
//   List<int> numbers = [10, 20, 30, 40, 50];
//   print(numbers);
// }
// void main() {
//   List<int> numbers = [12, 45, 7, 89, 23];
//
//   int max = numbers[0];
//   for (int n in numbers) {
//     if (n > max) {
//       max = n;
//     }
//   }
//
//   print("Largest number: $max");
// }

// void main() {
//   List<int> numbers = [10, 20, 30, 40];
//   int sum = 0;
//
//   for (int n in numbers) {
//     sum += n;
//   }
//
//   print("Sum = $sum");
// }
// void main() {
//   List<int> numbers = [1, 2, 3, 4, 5];
//   List<int> reversedList = numbers.reversed.toList();
//
//   print(reversedList);
// }
// void main() {
//   List<int> numbers = [1, 2, 2, 3, 4, 4, 5];
//
//   List<int> uniqueList = numbers.toSet().toList();
//   print(uniqueList);
// }
// map
// void main() {
//   Map<String, dynamic> student = {
//     'name': 'Karan',
//     'age': 20,
//     'marks': 85
//   };
//
//   print(student);
// }

// void main() {
//   Map<String, dynamic> student = {
//     'name': 'Karan',
//     'age': 20,
//   };
//
//   student['city'] = 'Pune';
//
//   print(student);
// }

// void main() {
//   Map<String, dynamic> student = {
//     'name': 'Karan',
//     'marks': 70,
//   };
//
//   student['marks'] = 90; // update
//
//   print(student);
// }

// void main() {
//   Map<String, dynamic> student = {
//     'name': 'Karan',
//     'age': 20,
//     'marks': 85,
//   };
//
//   // Keys
//   print("Keys:");
//   student.keys.forEach((k) => print(k));
//
//   // Values
//   print("Values:");
//   student.values.forEach((v) => print(v));
// }

// void main() {
//   Map<String, dynamic> student = {
//     'name': 'Karan',
//     'age': 20,
//     'marks': 85,
//   };
//
//   student.remove('age');
//
//   print(student);
// }

// void main() {
//   Map<String, int> marks = {
//     'Amit': 78,
//     'Ravi': 92,
//     'Neha': 88,
//   };
//
//   String topper = '';
//   int highest = 0;
//
//   marks.forEach((name, score) {
//     if (score > highest) {
//       highest = score;
//       topper = name;
//     }
//   });
//
//   print("Topper: $topper ($highest)");
// }

// void main() {
//   Set<int> numbers = {1, 2, 3};
//
//   numbers.add(4);
//   numbers.add(5);
//
//   print(numbers);
// }
// void main() {
//   Set<int> numbers = {1, 2, 3};
//
//   numbers.add(2); // duplicate
//   numbers.add(3); // duplicate
//
//   print(numbers); // duplicates ignored
// }
// void main() {
//   Set<int> numbers = {1, 2, 3, 4};
//
//   numbers.remove(3);
//
//   print(numbers);
// }
//
// void main() {
//   Set<int> numbers = {1, 2, 3};
//
//   List<int> list = numbers.toList();
//   print(list);
// }
// void main() {
//   Set<int> a = {1, 2, 3};
//   Set<int> b = {3, 4};
//
//   print(a.difference(b));
// }

// void main() {
//   Set<int> a = {1, 2, 3};
//   Set<int> b = {3, 4, 5};
//
//   print(a.union(b));
// }



