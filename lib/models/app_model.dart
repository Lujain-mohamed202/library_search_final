class AppModel {
  final List<Book> books;

  new({required this.books});
  factory AppModel.fromJson(List json) {
    final templist = json
        .map<Book>(
          (book) => Book(
            id: book["id"],
            imageUrl: book["imageUrl"] ?? "",
            price: book["price"],
            rate: book["rate"],
            description: book["description"] ?? "",
            title: book["title"] ?? "",
            author: book["author"] ?? "",
          ),
        )
        .toList();
    return AppModel(books: templist);
  }
}

class Book {
  final int id;
  final String imageUrl;
  final num price;
  final num rate;
  final String description;
  final String title;
  final String author;

  new({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.rate,
    required this.description,
    required this.title,
    required this.author,
  });
}

// "id": 1,
//     "imageUrl": "https://covers.openlibrary.org/b/id/11153271-L.jpg",
//     "price": 180,
//     "title": "Obra Selecta",
//     "author": "Cyril Connolly",
//     "description": "A collection of selected works — a compilation of key writings",
//     "rate": 4.1
