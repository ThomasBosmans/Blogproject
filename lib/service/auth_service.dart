import 'package:frontend/dtos/user_dto.dart';

class AuthService {
  final List<UserDto> _users = [
    UserDto(username: 'Danny', password: 'Danny123!'),
    UserDto(username: 'Franky', password: 'Franky123!'),
  ];

  String? _authToken;

  bool isAuthenticated() => _authToken != null;

  Future<String?> login(String name, String password) async {
    
    try {
      final userExists = _users.any((u) => 
        u.username == name &&
        u.password == password
      );

      if (userExists){
        _authToken = "mocked_token_$name";
        return _authToken;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<bool> logout() async {
    _authToken = null;
    return true;
  }
}