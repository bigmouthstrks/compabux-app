class Book {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String description;
  final List<String> isbn;
  final List<Edition> editions;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.description,
    required this.isbn,
    required this.editions,
  });
}

class Edition {
  final String id;
  final String format;
  final String publisher;
  final String publishedDate;
  final int pageCount;

  const Edition({
    required this.id,
    required this.format,
    required this.publisher,
    required this.publishedDate,
    required this.pageCount,
  });
}
