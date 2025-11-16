class Book {
  String title;
  String author;
  String description;
  String? image;

  Book({
    required this.title,
    required this.author,
    required this.description,
    this.image,
  });
}