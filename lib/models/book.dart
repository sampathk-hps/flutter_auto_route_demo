class Book {
  final int id;
  final String name;
  final String? desc;

  Book({required this.id, required this.name, this.desc});

  @override
  String toString() {
    return 'Book{id: $id, name: $name, desc: $desc}';
  }
}
