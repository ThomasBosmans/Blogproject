import 'package:flutter/material.dart';
import 'package:frontend/service/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService;
  bool isLoading = false;
  String? error;

  LoginViewModel(this._authService);

  Future<String> login(String username, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await _authService.login(username, password);

      if (response == null || response.isEmpty){
        return "Invalid username or password.";
      }
      return "Login successful.";

    } catch (err){
      return "Something went wrong: $err";

    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
