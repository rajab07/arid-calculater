import 'package:get/get.dart';
import '../controllers/database_controller.dart';
import '../controllers/cgpa_controller.dart';
import '../data/dao/subject_dao.dart';
import '../data/dao/semester_dao.dart';
import '../data/models/subject.dart' as model;
import '../data/models/semester.dart' as model;
import '../core/utils/gpa_calculator.dart';
import '../core/constants/app_constants.dart';

class GPAController extends GetxController {
  final DatabaseController databaseController;

  late SubjectDao subjectDao;
  late SemesterDao semesterDao;
  bool _daoInitialized = false;

  GPAController(this.databaseController);

  // Reactive variables
  final RxList<model.Subject> subjects = <model.Subject>[].obs;
  final RxDouble gpa = 0.0.obs;
  final RxInt totalCreditHours = 0.obs;
  final RxBool isLoading = false.obs;

  // Form variables
  final RxString courseName = ''.obs;
  final RxInt creditHours = 1.obs;
  final RxDouble totalMarks = 100.0.obs;
  final RxDouble obtainedMarks = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  void _initializeController() async {
    try {
      // Wait for database to be ready
      print('GPA Controller: Waiting for database initialization...');
      await databaseController.waitForInitialization();
      print('GPA Controller: Database initialized, accessing DAOs...');
      
      // Now access the DAOs
      subjectDao = databaseController.subjectDao;
      semesterDao = databaseController.semesterDao;
      _daoInitialized = true;
      
      print('GPA Controller: DAOs accessed successfully');
      loadSubjects();
    } catch (e) {
      print('GPA Controller initialization error: $e');
      Get.snackbar(AppConstants.error, 'Failed to initialize GPA controller: $e');
    }
  }

  void loadSubjects() async {
    isLoading.value = true;
    try {
      // For GPA screen, we might need to handle current semester
      // For now, load all subjects or handle per semester
      subjects.clear();
      calculateGPA();
    } catch (e) {
      Get.snackbar(AppConstants.error, 'Failed to load subjects');
    } finally {
      isLoading.value = false;
    }
  }

  void addSubject() {
    if (courseName.value.trim().isEmpty ||
        creditHours.value <= 0 ||
        totalMarks.value <= 0 ||
        obtainedMarks.value < 0 ||
        obtainedMarks.value > totalMarks.value) {
      Get.snackbar(AppConstants.error, 'Please fill all fields correctly. Obtained marks must be less than or equal to total marks.');
      return;
    }

    final subject = model.Subject(
      courseName: courseName.value.trim(),
      creditHours: creditHours.value,
      totalMarks: totalMarks.value,
      obtainedMarks: obtainedMarks.value,
      semesterId: 0, // Will be set when saving semester
    );

    subjects.add(subject);
    calculateGPA();

    // Reset form
    courseName.value = '';
    creditHours.value = 1;
    totalMarks.value = 100.0;
    obtainedMarks.value = 0.0;
  }

  void removeSubject(int index) {
    subjects.removeAt(index);
    calculateGPA();
  }

  void calculateGPA() {
    final subjectMaps = subjects
        .map((s) => {'grade': s.grade, 'creditHours': s.creditHours})
        .toList();

    gpa.value = GpaCalculator.calculateGPA(subjectMaps);
    totalCreditHours.value = subjects.fold<int>(
      0,
      (sum, s) => sum + s.creditHours,
    );
  }

  Future<void> saveSemester(String semesterName) async {
    if (subjects.isEmpty) {
      Get.snackbar(AppConstants.error, 'Add at least one subject');
      return;
    }

    // Check if DAOs are initialized
    if (!_isInitialized()) {
      Get.snackbar(AppConstants.error, 'Database not ready. Please try again.');
      return;
    }

    isLoading.value = true;
    try {
      print('Saving semester: $semesterName');
      
      // Save semester
      final semester = model.Semester(
        name: semesterName,
        gpa: gpa.value,
        totalCreditHours: totalCreditHours.value,
      );

      final semesterId = await semesterDao.insertSemester(semester);
      print('Semester saved with ID: $semesterId');

      // Save subjects with semester ID
      for (var subject in subjects) {
        final subjectWithId = subject.copyWith(semesterId: semesterId);
        final subjectId = await subjectDao.insertSubject(subjectWithId);
        print('Subject saved with ID: $subjectId');
      }

      Get.snackbar(AppConstants.success, 'Semester saved successfully', duration: const Duration(seconds: 2));
      
      // Clear subjects and reset GPA
      subjects.clear();
      calculateGPA();

      // Refresh CGPA controller if it's been instantiated
      if (Get.isRegistered<CGPAController>()) {
        final cgpaController = Get.find<CGPAController>();
        await Future.delayed(const Duration(milliseconds: 500));
        cgpaController.refreshData();
      }
    } catch (e) {
      print('Error saving semester: $e');
      Get.snackbar(AppConstants.error, 'Failed to save semester: $e', duration: const Duration(seconds: 3));
    } finally {
      isLoading.value = false;
    }
  }

  bool _isInitialized() {
    return _daoInitialized;
  }

  void resetForm() {
    courseName.value = '';
    creditHours.value = 1;
    totalMarks.value = 100.0;
    obtainedMarks.value = 0.0;
  }
}
