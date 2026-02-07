import 'package:frontend/dtos/user_dto.dart';

class AuthService {
  final List<UserDto> _users = [
    UserDto(username: 'Danny', password: 'Danny123!'),
    UserDto(username: 'Franky', password: 'Franky123!'),
  ];

  Future<bool> login(String name, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));

    return _users.any(
          (user) => user.username == name && user.password == password,
    );
  }
}