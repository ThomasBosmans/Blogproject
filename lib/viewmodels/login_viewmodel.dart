import 'package:flutter/material.dart';
import 'package:frontend/service/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService;
  bool isLoading = false;
  String? error;

  LoginViewModel(this._authService);

  Future<bool> login(String username, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await _authService.login(username, password);

      if (response == null || response.isEmpty){
        error = "Login failed";
      }
      return true;

    } catch (err){
      error = "Something went wrong: $err";
      return false;

    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
