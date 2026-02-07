import 'dart:io';

class MyUser {
  static const String collectionName = 'Users';
  String id;
  String name;
  String email;
  String? profileImage;

  MyUser({required this.id, required this.name, required this.email, this.profileImage});

  MyUser.fromJson(Map<String, dynamic> json)
    : this(id: json['id'], name: json['name'], email: json['email'], profileImage: json['profileImage']);

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'profileImage': profileImage};
  }
}
