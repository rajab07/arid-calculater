import 'package:get/get.dart';
import 'dart:async';
import '../data/db/database.dart';
import '../data/dao/subject_dao.dart';
import '../data/dao/semester_dao.dart';

class DatabaseController extends GetxController {
  late AppDatabase database;
  late SubjectDao subjectDao;
  late SemesterDao semesterDao;

  final RxBool isInitialized = false.obs;
  late Completer<void> _initCompleter;

  @override
  void onInit() {
    super.onInit();
    _initCompleter = Completer<void>();
    // Initialize asynchronously to avoid blocking UI thread
    Future.microtask(() => initializeDatabase());
  }

  void initializeDatabase() async {
    try {
      print('Starting database initialization...');
      // Yield control to allow UI to render
      await Future.delayed(const Duration(milliseconds: 100));
      
      database = AppDatabase();
      print('Database created');
      
      subjectDao = SubjectDao(database);
      print('SubjectDao created');
      
      semesterDao = SemesterDao(database);
      print('SemesterDao created');
      
      isInitialized.value = true;
      _initCompleter.complete();
      print('Database initialization completed successfully');
    } catch (e) {
      print('Error initializing database: $e');
      if (!_initCompleter.isCompleted) {
        _initCompleter.completeError(e);
      }
      Get.snackbar('Error', 'Failed to initialize database: $e', duration: const Duration(seconds: 3));
    }
  }

  Future<void> waitForInitialization() => _initCompleter.future;

  @override
  void onClose() {
    if (isInitialized.value) {
      database.close();
    }
    super.onClose();
  }
}
