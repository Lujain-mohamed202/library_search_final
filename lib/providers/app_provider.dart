import 'package:flutter/foundation.dart';
import 'package:library_search_final/models/app_model.dart';
import 'package:library_search_final/services/app_service.dart';

class AppProvider extends ChangeNotifier {
  AppModel? books;
  Future<void> GetBookByName(String title) async {
    books = await AppService.GetBooks(title);
    notifyListeners();
  }
}
