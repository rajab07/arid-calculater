import 'package:get/get.dart';
import '../controllers/database_controller.dart';
import '../data/dao/semester_dao.dart';
import '../data/dao/subject_dao.dart';
import '../data/models/semester.dart' as model;
import '../core/utils/gpa_calculator.dart';
import '../core/constants/app_constants.dart';

class CGPAController extends GetxController {
  final DatabaseController databaseController;

  late SemesterDao semesterDao;
  late SubjectDao subjectDao;

  CGPAController(this.databaseController);

  // Reactive variables
  final RxList<model.Semester> semesters = <model.Semester>[].obs;
  final RxDouble cgpa = 0.0.obs;
  final RxDouble percentage = 0.0.obs;
  final RxInt totalCreditHours = 0.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  void _initializeController() async {
    try {
      // Wait for database to be ready
      print('CGPA Controller: Waiting for database initialization...');
      await databaseController.waitForInitialization();
      print('CGPA Controller: Database initialized, accessing DAOs...');
      
      // Now access the DAOs
      semesterDao = databaseController.semesterDao;
      subjectDao = databaseController.subjectDao;
      
      print('CGPA Controller: DAOs accessed successfully');
      await Future.delayed(const Duration(milliseconds: 100));
      loadSemesters();
    } catch (e) {
      print('CGPA Controller initialization error: $e');
      Get.snackbar(AppConstants.error, 'Failed to initialize CGPA controller: $e');
    }
  }

  void loadSemesters() async {
    isLoading.value = true;
    try {
      final loadedSemesters = await semesterDao.getAllSemesters();
      print('Loaded ${loadedSemesters.length} semesters');
      semesters.assignAll(loadedSemesters);
      calculateCGPA();
    } catch (e) {
      print('Error loading semesters: $e');
      Get.snackbar(AppConstants.error, 'Failed to load semesters: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void calculateCGPA() {
    if (semesters.isEmpty) {
      cgpa.value = 0.0;
      percentage.value = 0.0;
      totalCreditHours.value = 0;
      return;
    }

    double totalWeightedGradePoints = 0.0;
    int creditSum = 0;

    for (var semester in semesters) {
      totalWeightedGradePoints += semester.gpa * semester.totalCreditHours;
      creditSum += semester.totalCreditHours;
    }

    cgpa.value = creditSum > 0 ? totalWeightedGradePoints / creditSum : 0.0;
    percentage.value = GpaCalculator.cgpaToPercentage(cgpa.value);
    totalCreditHours.value = creditSum;
  }

  Future<void> deleteSemester(int id) async {
    try {
      // Delete all subjects for this semester first
      await subjectDao.deleteSubjectsBySemester(id);
      // Then delete the semester
      await semesterDao.deleteSemester(id);
      loadSemesters();
      Get.snackbar(AppConstants.success, 'Semester deleted');
    } catch (e) {
      print('Error deleting semester: $e');
      Get.snackbar(AppConstants.error, 'Failed to delete semester: $e');
    }
  }

  void refreshData() {
    loadSemesters();
  }
}
