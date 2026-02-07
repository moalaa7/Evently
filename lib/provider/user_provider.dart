import 'dart:io';

import 'package:evently/Utilis/firebaseutilis.dart';
import 'package:evently/models/my_user.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  MyUser? currentUser;
   bool _loaded = false;

  Future<MyUser?> loadUser(String uid) async {
    if (_loaded) return currentUser;

    currentUser = await FireBaseUtilis.readUser(uid);
    _loaded = true;
    notifyListeners();
    return currentUser;
  }

  void clearUser() {
    currentUser = null;
    _loaded = false;
    notifyListeners();
  }

  void updateUser(MyUser user) {
    currentUser = user;
    notifyListeners();
  }
  
  void updateUserImage(String image) async {
    currentUser?.profileImage = image;

    notifyListeners();
  }
   Future<void> updateuser(MyUser user,) async {
    await FireBaseUtilis.getUsersCollection()
        .doc(user.id)
        .update(user.toJson()).timeout(Duration(milliseconds: 500),onTimeout: () {},);
currentUser=user;
    notifyListeners();
  }



}
