import 'package:dio/dio.dart';
import 'package:library_search_final/models/app_model.dart';

class AppService {
  static Dio dio = Dio();
  static Future<AppModel> GetBooks(String title) async {
    Response response = await dio.get(
      "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title",
    );
    return AppModel.fromJson(response.data);
  }
}
