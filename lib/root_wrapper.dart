import 'package:evently/Ui/on_boarding/on_boarding.dart';
import 'package:evently/provider/app_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Ui/on_boarding/intro_screen.dart';
import 'auth_wrapper.dart';

class RootWrapper extends StatelessWidget {
  const RootWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();

    if (appState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!appState.isOnboardingDone) {
      return IntroductionScreen();
    }

    return   AuthWrapper();
  }
}
