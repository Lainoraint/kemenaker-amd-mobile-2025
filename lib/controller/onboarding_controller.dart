import 'package:shared_preferences/shared_preferences.dart';

class OnboardingController {
  final List<OnboardingItem> items = [
    OnboardingItem(
      title: "Catat Pemasukan",
      description: "Simpan seluruh pemasukan Anda dengan mudah.",
    ),
    OnboardingItem(
      title: "Catat Pengeluaran",
      description: "Kelola pengeluaran harian agar lebih terkontrol.",
    ),
    OnboardingItem(
      title: "Analisa Keuangan",
      description: "Lihat ringkasan kondisi keuangan Anda.",
    ),
  ];

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("onboarding_done", true);
  }

  int getTotalPages() {
    return items.length;
  }

  OnboardingItem getItem(int index) {
    return items[index];
  }

  bool isLastPage(int currentIndex) {
    return currentIndex == getTotalPages() - 1;
  }

  String getButtonText(int currentIndex) {
    return isLastPage(currentIndex) ? "Mulai" : "Lanjut";
  }
}

class OnboardingItem {
  final String title;
  final String description;

  OnboardingItem({required this.title, required this.description});
}
