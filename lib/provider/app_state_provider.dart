import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStateProvider extends ChangeNotifier {
  AppStateProvider() {
    // Kick off async initialization as soon as provider is created.
    loadAppState();
  }

  bool isOnboardingDone = false;
  bool isLoading = true;

  Future<void> loadAppState() async {
    final prefs = await SharedPreferences.getInstance();
    isOnboardingDone = prefs.getBool('onboardingDone') ?? false;
    isLoading = false;
    notifyListeners();
  }

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingDone', true);
    isOnboardingDone = true;
    notifyListeners();
  }
}
