// Abstract class Animal
abstract class Animal {
  // Private field
  String _name;

  // Constructor
  Animal(this._name);

  // Abstract method
  void makeSound();

  // Concrete method
  String getName() => _name;
}

// ------------------- Lion -------------------
class Lion extends Animal {
  double _maneSize; // private property

  // Constructor
  Lion(String name, this._maneSize) : super(name);

  // Getter with validation
  double get maneSize => _maneSize;

  // Setter with validation
  set maneSize(double size) {
    if (size > 0) {
      _maneSize = size;
    } else {
      throw Exception("Mane size must be positive.");
    }
  }

  @override
  void makeSound() {
    print("Roarrr!");
  }
}

// ------------------- Elephant -------------------
class Elephant extends Animal {
  double _trunkLength; // private property

  Elephant(String name, this._trunkLength) : super(name);

  double get trunkLength => _trunkLength;

  set trunkLength(double length) {
    if (length > 0) {
      _trunkLength = length;
    } else {
      throw Exception("Trunk length must be positive.");
    }
  }

  @override
  void makeSound() {
    print("Pawoooo!");
  }
}

// ------------------- Parrot -------------------
class Parrot extends Animal {
  int _vocabularySize; // private property

  Parrot(String name, this._vocabularySize) : super(name);

  int get vocabularySize => _vocabularySize;

  set vocabularySize(int size) {
    if (size >= 0) {
      _vocabularySize = size;
    } else {
      throw Exception("Vocabulary size cannot be negative.");
    }
  }

  @override
  void makeSound() {
    print("Hello! Squawk!");
  }
}

// ------------------- Main Function -------------------
void main() {
  // List of animals
  List<Animal> zoo = [];

  // Adding animals
  zoo.add(Lion("Simba", 25.5));
  zoo.add(Elephant("Dumbo", 150.0));
  zoo.add(Parrot("Polly", 50));

  // Loop through animals
  for (var animal in zoo) {
    print("Animal: ${animal.getName()}");

    if (animal is Lion) {
      print("Mane Size: ${animal.maneSize} cm");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.trunkLength} cm");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.vocabularySize} words");
    }

    // Sound
    animal.makeSound();
    print("-------------------------");
  }
}
