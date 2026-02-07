import 'package:evently/provider/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Ui/Auth/login.dart';
import 'Ui/home/homeScreen.dart';
import 'models/my_user.dart';
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  Widget build(BuildContext context) {
    final userProvider = context.read<UserProvider>();

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final firebaseUser = snapshot.data;

        if (firebaseUser == null) {
          // Defer clearUser() until after build phase completes
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              userProvider.clearUser();
            }
          });
          return   Login();
        }

        return FutureBuilder<MyUser?>(
          future: userProvider.loadUser(firebaseUser.uid),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            return  HomeScreen();
          },
        );
      },
    );
  }
}
