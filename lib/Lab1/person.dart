class Person {
  String _secret = "Hidden";  // Private variable
}

void main() {
  Person p = Person();
  print(p._secret);
}
