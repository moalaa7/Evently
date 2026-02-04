import 'package:evently/models/my_user.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  MyUser? currentUser;

  void updateUser(MyUser user) {
    currentUser = user;
    notifyListeners();
  }

  void clearUser() {
    currentUser = null;
    notifyListeners();
  }
}
