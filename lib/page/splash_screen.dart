import 'package:flutter/material.dart';
import 'package:skill_test_maganghub/page/dashboard_page.dart';
import 'package:skill_test_maganghub/page/onboarding_page.dart';
import 'package:skill_test_maganghub/controller/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController _controller = SplashController();

  @override
  void initState() {
    super.initState();
    _navigateToNextPage();
  }

  Future<void> _navigateToNextPage() async {
    await _controller.waitSplashDuration();

    if (!mounted) return;

    final isCompleted = await _controller.isOnboardingCompleted();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            isCompleted ? const DashboardPage() : const OnboardingPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
