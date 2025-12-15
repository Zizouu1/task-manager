import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;

  final List<User> _mockUsers = [
    User(id: 'admin1', name: 'Admin User', role: UserRole.admin),
    User(id: 'user1', name: 'John Doe', role: UserRole.user),
    User(id: 'user2', name: 'Jane Smith', role: UserRole.user),
  ];

  User? get currentUser => _currentUser;
  List<User> get mockUsers => _mockUsers;

  bool get isAdmin => _currentUser?.role == UserRole.admin;

  void login(User user) {
    _currentUser = user;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
