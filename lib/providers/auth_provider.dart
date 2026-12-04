import 'package:flutter/foundation.dart';
import 'package:library_search_final/models/auth_model.dart';
import 'package:library_search_final/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;
  Future<bool> signup({
    required String name,
    required String phone,
    required String password,
    required String email,
  }) async {
    final response = await AuthService.signup(
      name: name,
      phone: phone,
      password: password,
      email: email,
    );
    auth = response;
    return response.status;
  }

  Future<bool> login({required String password, required String email}) async {
    final response = await AuthService.login(email: email, password: password);
    auth = response;
    return response.status;
  }
}
