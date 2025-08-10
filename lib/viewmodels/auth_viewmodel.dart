import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

// Define a StateNotifier for the AuthViewModel
class AuthViewModel extends StateNotifier<UserModel?> {
  AuthViewModel() : super(null);

  // In-memory user storage
  final List<UserModel> _users = [];

  // Signup logic
  Future<String> signUp(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      return 'Username and password cannot be empty';
    }
    if (_users.any((user) => user.username == username)) {
      return 'Username already exists';
    }
    _users.add(UserModel(username: username, password: password, isLoggedIn: true));
    state = UserModel(username: username, password: password, isLoggedIn: true);
    return 'Success';
  }

  // Login logic
  Future<String> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      return 'Username and password cannot be empty';
    }
    final user = _users.firstWhere(
          (user) => user.username == username && user.password == password,
      orElse: () => UserModel(username: '', password: '', isLoggedIn: false),
    );
    if (user.username.isEmpty) {
      return 'Invalid username or password';
    }
    state = UserModel(username: username, password: password, isLoggedIn: true);
    return 'Success';
  }

  // Logout logic
  void logout() {
    state = null;
  }
}

// Define the StateNotifierProvider
final authViewModelProvider = StateNotifierProvider<AuthViewModel, UserModel?>(
      (ref) => AuthViewModel(),
);

// Define FutureProviders for async operations
final signUpProvider = FutureProvider.family<String, Map<String, String>>((ref, credentials) async {
  final authViewModel = ref.watch(authViewModelProvider.notifier);
  return authViewModel.signUp(credentials['username']!, credentials['password']!);
});

final loginProvider = FutureProvider.family<String, Map<String, String>>((ref, credentials) async {
  final authViewModel = ref.watch(authViewModelProvider.notifier);
  return authViewModel.login(credentials['username']!, credentials['password']!);
});