import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/database_controller.dart';
import 'controllers/gpa_controller.dart';
import 'controllers/cgpa_controller.dart';
import 'controllers/university_controller.dart';
import 'routes/app_routes.dart';
import 'core/constants/app_constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(DatabaseController());
  Get.put(UniversityController());

  // Controllers
  Get.lazyPut(() => GPAController(Get.find<DatabaseController>()));
  Get.lazyPut(() => CGPAController(Get.find<DatabaseController>()));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        cardTheme: const CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(AppConstants.cardBorderRadius),
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.cardBorderRadius,
              ),
            ),
          ),
        ),
      ),
      initialRoute: AppConstants.splashRoute,
      getPages: AppRoutes.routes,
    );
  }
}
