import 'package:dio/dio.dart';

class AuthService {
  final Dio dio = Dio();

  Future<String> loginService(String username, String password) async {
    final response = await dio.post(
      'https://dummyjson.com/auth/login',
      data: {
        "username": username,
        "password": password,
      },
    );

    return response.data['accessToken'];
  }
}
