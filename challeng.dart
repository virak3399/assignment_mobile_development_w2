//challenge 1
// class Point {
//   int x = 0;
//   int y = 0;

// Point({required this.x, required this.y});

//   void translate(int deltaX, int deltaY) {
//     //TODO
//     x += deltaX;
//     y += deltaY;

//   }
// }

// void main() {
//   Point p1 = Point(x: 10, y: 20);
//   print('(${p1.x}, ${p1.y})');

//   p1.translate(5, 2);
//   print('(${p1.x}, ${p1.y})');
//}

//challeng 2
// Challenge 2
// class Point {
//   int dx;
//   int dy;

//   Point({required this.dx, required this.dy});

//   int x() {
//     return dx;
//   }

//   int y() {
//     return dy;
//   }
// }

// class Rectangle {
//   Point topLeft;
//   Point bottomRight;
//   Rectangle({required this.topLeft, required this.bottomRight});

//   int findArea() {
//     int height = topLeft.dy - topLeft.dx;
//     int width = bottomRight.dy - bottomRight.dx;
//     int area = height * width;
//     return area;
//   }

//   String toString() {
//     return "The rectangle area is ${findArea()}";
//   }
// }

// void main() {
//   Rectangle rectangle = Rectangle(
//     topLeft: Point(dx: 1, dy: 2),
//     bottomRight: Point(dx: 1, dy: 5),
//   );
//    print(rectangle);
// }

//challenge 3

// class Person {
//   String firstName;
//   String lastName;

//   Person(this.firstName, this.lastName);
//   String get fullName => '$firstName $lastName';
// }

// void main() {
//   Person p = Person('yem', 'dara');
//   print(p.fullName);
// }

//challeng 4
//key word we can use to ensure the attribute are set only onece is final.
class Point {
  final int x;
  final int y;

  Point({required this.x, required this.y});

  Point translate(int deltaX, int deltaY) {
    return Point(x: x + deltaX, y: y + deltaY); 
    
  }
  


}

void main() {
  Point p1 = Point(x: 10, y: 20);
  print('(${p1.x}, ${p1.y})');

  Point p2 = p1.translate(5, 2);
  print('(${p2.x}, ${p2.y})');
}
