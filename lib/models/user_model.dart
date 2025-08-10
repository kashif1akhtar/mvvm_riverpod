class UserModel {
  final String username;
  final String password;
  final bool isLoggedIn;

  UserModel({
    required this.username,
    required this.password,
    this.isLoggedIn = false,
  });
}