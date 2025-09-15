
class Book {
  String title;
  String author;
  double price;


  Book(this.title, this.author, this.price);

  // Method to calculate discounted price
  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }


  void displayBook(double discountPercent) {
    print("Title: $title");
    print("Author: $author");
    print("Price: \$${price.toStringAsFixed(2)}");
    print("Discounted Price (${discountPercent.toStringAsFixed(0)}% off): "
        "\$${discountedPrice(discountPercent).toStringAsFixed(2)}");
    print("----------------------------");
  }
}


class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department) : super(name, salary);

  void displayInfo() {
    print("Manager Name: $name");
    print("Salary: \$${salary.toStringAsFixed(2)}");
    print("Department: $department");
    print("----------------------------");
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage)
      : super(name, salary);

  void displayInfo() {
    print("Developer Name: $name");
    print("Salary: \$${salary.toStringAsFixed(2)}");
    print("Programming Language: $programmingLanguage");
    print("----------------------------");
  }
}


abstract class Appliance {
  void turnOn();
  void turnOff();
}

class Fan extends Appliance {
  @override
  void turnOn() {
    print("Fan is now running.");
  }

  @override
  void turnOff() {
    print("Fan is switched off.");
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print("Light is switched on.");
  }

  @override
  void turnOff() {
    print("Light is switched off.");
  }
}

void main() {

  print("=== Book Details ===");
  Book b1 = Book("Dart Programming", "John Doe", 500.0);
  Book b2 = Book("Flutter Development", "Jane Smith", 700.0);
  b1.displayBook(10); // 10% discount
  b2.displayBook(20); // 20% discount


  print("=== Employee Details ===");
  Manager m1 = Manager("Alice", 80000, "HR");
  Developer d1 = Developer("Bob", 90000, "Dart & Flutter");
  m1.displayInfo();
  d1.displayInfo();


  print("=== Appliances ===");
  Fan fan = Fan();
  Light light = Light();

  fan.turnOn();
  fan.turnOff();

  light.turnOn();
  light.turnOff();
}
