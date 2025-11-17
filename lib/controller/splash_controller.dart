import 'package:shared_preferences/shared_preferences.dart';

class SplashController {
  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("onboarding_done") ?? false;
  }

  Future<void> waitSplashDuration() async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
