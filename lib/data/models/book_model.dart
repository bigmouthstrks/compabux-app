class BookModel {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String description;
  final List<String> isbn;
  final List<EditionModel> editions;

  const BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.description,
    required this.isbn,
    required this.editions,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      coverUrl: json['coverUrl'] as String,
      description: json['description'] as String,
      isbn: List<String>.from(json['isbn'] as List),
      editions: (json['editions'] as List)
          .map((e) => EditionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'coverUrl': coverUrl,
      'description': description,
      'isbn': isbn,
      'editions': editions.map((e) => e.toJson()).toList(),
    };
  }
}

class EditionModel {
  final String id;
  final String format;
  final String publisher;
  final String publishedDate;
  final int pageCount;

  const EditionModel({
    required this.id,
    required this.format,
    required this.publisher,
    required this.publishedDate,
    required this.pageCount,
  });

  factory EditionModel.fromJson(Map<String, dynamic> json) {
    return EditionModel(
      id: json['id'] as String,
      format: json['format'] as String,
      publisher: json['publisher'] as String,
      publishedDate: json['publishedDate'] as String,
      pageCount: json['pageCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'format': format,
      'publisher': publisher,
      'publishedDate': publishedDate,
      'pageCount': pageCount,
    };
  }
}
