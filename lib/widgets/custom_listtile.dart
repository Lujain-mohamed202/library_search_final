import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:library_search_final/models/app_model.dart';

class CustomListtile extends StatelessWidget {
  final Book book;

  const new({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(book.imageUrl),
        title: Text(book.title),
        subtitle: Text("\$${book.price}"),
        trailing: Row(
          mainAxisSize: .min,
          children: [Text("${book.rate}"), Icon(Icons.star)],
        ),
      ),
    );
  }
}
