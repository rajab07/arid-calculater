import 'package:get/get.dart';

class UniversityController extends GetxController {
  final selectedUniversity = ''.obs;
  final searchQuery = ''.obs;

  final universities = <String>[
    'PMAS Arid Agriculture University Rawalpindi',
    'Arid University',
    'University of the Punjab',
    'Lahore University of Management Sciences',
    'National University of Sciences and Technology',
    'Pakistan Institute of Engineering and Applied Sciences',
    'Quaid-i-Azam University',
    'University of Karachi',
    'University of Engineering and Technology Lahore',
    'University of Peshawar',
    'Bahauddin Zakariya University',
    'University of Islamabad',
    'FAST National University of Computer and Emerging Sciences',
    'Institute of Space Technology',
    'Air University',
    'Pakistan Air Force Academy',
    'University of Management and Technology',
    'Iqra University',
    'Muhammad Ali Jinnah University',
    'Preston University',
    'University of Wah',
    'COMSATS University Islamabad',
    'Abbottabad University of Science and Technology',
    'Capital University of Science and Technology',
    'Riphah International University',
    'Iqra National University',
  ];

  bool get hasSelected => selectedUniversity.isNotEmpty;

  String get displayUniversity =>
      selectedUniversity.value.isNotEmpty ? selectedUniversity.value : 'Select University';

  List<String> get filteredUniversities {
    if (searchQuery.value.isEmpty) {
      return universities;
    }
    return universities
        .where((university) => university
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase()))
        .toList();
  }

  void selectUniversity(String university) {
    selectedUniversity.value = university;
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchQuery.value = '';
  }

  void clearSelection() {
    selectedUniversity.value = '';
  }
}
