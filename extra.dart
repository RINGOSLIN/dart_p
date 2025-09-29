// Abstract class Shape
abstract class Shape {
  double area(); // abstract method
}

// Circle class implements Shape
class Circle extends Shape {
  final double radius;

  Circle(this.radius);

  @override
  double area() {
    return 3.14159 * radius * radius;
  }
}

// Rectangle class implements Shape
class Rectangle extends Shape {
  final double width;
  final double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }
}

void main() {
  // Create a list of shapes
  List<Shape> shapes = [
    Circle(5),
    Rectangle(4, 6),
    Circle(2.5),
  ];

  // Loop through shapes and print their areas
  for (var shape in shapes) {
    print("Area: ${shape.area()}");
  }
}
