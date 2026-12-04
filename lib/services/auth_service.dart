import 'package:dio/dio.dart';
import 'package:library_search_final/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<AuthModel> signup({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
      },
    );
    return AuthModel.fromJson(response.data);
  }

  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"email": email, "password": password},
    );

    var model = AuthModel.fromJson(response.data);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", model.data!["token"]);

    return model;
  }
}
