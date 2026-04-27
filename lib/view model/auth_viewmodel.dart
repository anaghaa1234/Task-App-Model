import 'package:flutter/foundation.dart';
import 'package:task/model/user_model.dart';

class AuthViewmodel extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  bool login(String email, String password) {
    if (email.isEmpty || password.isEmpty) return false;

    if (_user != null && _user!.email == email && _user!.password == password) {
      return true;
    }
    return false;
  }

  bool Signup(String email, String password) {
    if (email.isEmpty || password.isEmpty) return false;
    _user = UserModel(email: email, password: password);
    notifyListeners();
    return true;
  }
}
