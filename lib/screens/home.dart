import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:library_search_final/providers/app_provider.dart';
import 'package:library_search_final/widgets/custom_listtile.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.read<AppProvider>();
    return Scaffold(
      body: Column(
        children: [
          SearchBar(
            hintText: "Search here ...",
            onChanged: (value) async {
              await provider.GetBookByName(value);
            },
          ),
          Consumer<AppProvider>(
            builder: ((context, value, child) {
              final data = value.books?.books;
              if (data == null) {
                return Center();
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      return CustomListtile(book: data[index]);
                    },
                  ),
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}
