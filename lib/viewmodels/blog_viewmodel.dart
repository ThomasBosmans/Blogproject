
import 'package:flutter/material.dart';
import 'package:frontend/dtos/blog_dto.dart';
import 'package:frontend/service/auth_service.dart';
import 'package:frontend/service/blog_service.dart';

class BlogViewModel extends ChangeNotifier{
    final AuthService _authService;
    final BlogService _blogService;
    String? error;

    BlogViewModel(this._authService, this._blogService);

    Future<bool> logout() async {
      error = null;
      notifyListeners();

      if (!_authService.isAuthenticated()) {
        error = "User is not authenticated, please log in.";
        notifyListeners();
        return false;
      }

      try {
        return await _authService.logout();
      } catch (err){
        error = "Something went wrong: $err";
        return false;
      } finally {
        notifyListeners();
      }
    }

    Future<List<BlogDto>> fetchBlogs() async {
      error = null;
      notifyListeners();

      if (!_authService.isAuthenticated()) {
        error = "User is not authenticated, please log in.";
        notifyListeners();
        return [];
      }

      try {
        return await _blogService.fetchBlogs();
      } catch (err){
        error = "Something went wrong: $err";
        return [];
      } finally {
        notifyListeners();
      }
    }
}