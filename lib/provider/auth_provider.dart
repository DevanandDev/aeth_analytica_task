import 'package:flutter/material.dart';
import 'package:productlist/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService service = AuthService();
  String? token;
  bool isLogin = false;

  Future<void> login(String username, String password) async {
    try {
      token = await service.loginService(username, password);
      isLogin = true;
      notifyListeners();
    } catch (e) {
      throw Exception('Login failed: $e');
    }finally {
      isLogin = false;
      notifyListeners();
    }
  }
}
