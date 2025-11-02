class Book {
  final String title;
  final List<String> authors;
  final int? coverId;

  Book({
    required this.title,
    required this.authors,
    this.coverId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'Título desconhecido',
      authors: (json['author_name'] as List?)?.map((a) => a.toString()).toList() ?? ['Autor desconhecido'],
      coverId: json['cover_i'],
    );
  }

  String? get coverUrl {
    if (coverId == null) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}
