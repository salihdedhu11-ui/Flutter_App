import 'package:flutter/material.dart';
import 'package:social_media_clone/constants.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';
import '../services/hive_service.dart';

class AuthController with ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<bool> signup(String name, String email, String password) async {
    _user = UserModel(id: const Uuid().v4(), email: email, name: name);
    await HiveService.saveUser(_user!.toMap());
    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password) async {
    if (email == AppText.sampleEmail && password == AppText.samplePassword) {
      _user = UserModel(id: const Uuid().v4(), email: email, name: 'Demo User');
      await HiveService.saveUser(_user!.toMap());
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _user = null;
    await HiveService.clearUser();
    notifyListeners();
  }

  void restoreSession() {
    final u = HiveService.getUser();
    if (u != null) {
      _user = u;
      notifyListeners();
    }
  }
}
