// class Person {
//   String? name;
//   int? age;
//
//   void display() {
//     print("Name: $name, Age: $age");
//   }
// }
// void main() {
//   Person p1 = Person();
//   p1.name = "Karan";
//   p1.age = 20;
//
//   p1.display();
// }
// class Person1 {
//   String? name;
//   int? age;
//
//   Person1(this.name, this.age);
//
//   void display() {
//     print("Name: $name, Age: $age");
//   }
// }
//
// class Person {
//   String? name;
//   int? age;
//
//   Person(this.name, this.age);
//
//   Person.guest() {
//     name = "Guest";
//     age = 0;
//   }
// }
// void main() {
//   Person p = Person.guest();
//   print(p.name);
// }
// class Person {
//   String name;
//   int age;
//
//   Person(this.name, this.age);
//
//   factory Person.child(String name) {
//     return Person(name, 10);
//   }
// }
// void main() {
//   Person child = Person.child("Ravi");
//   print(child.age);
// }
// class Person {
//   String _name;
//   int _age;
//
//   Person(this._name, this._age);
//
//   // Getter
//   String get name => _name;
//
//   int get age => _age;
//
//   // Setter
//   set age(int value) {
//     if (value > 0) {
//       _age = value;
//     }
//   }
// }
// void main() {
//   Person p = Person("Karan", 20);
//
//   print(p.name);
//   p.age = 25;
//   print(p.age);
// }
// class Person {
//   String _name;
//   int _age;
//
//   Person(this._name, this._age);
//
//   void introduce() {
//     print("Hi, I am $_name and I am $_age years old.");
//   }
//
//   String get name => _name;
//
//   int get age => _age;
//
//   set age(int value) {
//     if (value > 0) {
//       _age = value;
//     }
//   }
// }
//
// void main() {
//   Person p1 = Person("Karan", 20);
//   Person p2 = Person("Amit", 22);
//   Person p3 = Person("Neha", 19);
//
//   p1.introduce();
//   p2.introduce();
//   p3.introduce();
// }
