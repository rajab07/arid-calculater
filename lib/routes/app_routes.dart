import 'package:get/get.dart';
import '../views/screens/splash_screen.dart';
import '../views/screens/university_selection_screen.dart';
import '../views/screens/home_screen.dart';
import '../views/screens/gpa_screen.dart';
import '../views/screens/cgpa_screen.dart';
import '../views/screens/history_screen.dart';
import '../core/constants/app_constants.dart';

class AppRoutes {
  static final routes = [
    GetPage(
      name: AppConstants.splashRoute,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppConstants.universitySelectionRoute,
      page: () => const UniversitySelectionScreen(),
    ),
    GetPage(
      name: AppConstants.homeRoute,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: AppConstants.gpaRoute,
      page: () => const GPAScreen(),
    ),
    GetPage(
      name: AppConstants.cgpaRoute,
      page: () => const CGPAScreen(),
    ),
    GetPage(
      name: AppConstants.historyRoute,
      page: () => const HistoryScreen(),
    ),
  ];
}