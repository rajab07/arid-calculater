import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/gpa_controller.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/subject_card.dart';
import '../widgets/add_subject_dialog.dart';
class GPAScreen extends StatelessWidget {
  const GPAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(GPAController(Get.find()));
    final gpaController = Get.find<GPAController>();

    return Scaffold(
      appBar: AppBar(title: const Text('GPA Calculator'), elevation: 0),
      body: Obx(() {
        if (gpaController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            // GPA Display
            Container(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              color: Theme.of(
                context,
              ).primaryColor.withAlpha((0.1 * 255).round()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildResultCard(
                    'GPA',
                    gpaController.gpa.value.toStringAsFixed(2),
                    Colors.blue,
                  ),
                  _buildResultCard(
                    'Credit Hours',
                    gpaController.totalCreditHours.value.toString(),
                    Colors.green,
                  ),
                ],
              ),
            ),

            // Subjects List
            Expanded(
              child: gpaController.subjects.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(
                        AppConstants.defaultPadding,
                      ),
                      itemCount: gpaController.subjects.length,
                      itemBuilder: (context, index) {
                        final subject = gpaController.subjects[index];
                        return SubjectCard(
                          subject: subject,
                          onDelete: () => gpaController.removeSubject(index),
                        );
                      },
                    ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSubjectDialog(context),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: ElevatedButton(
          onPressed: () => _showSaveSemesterDialog(context),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.cardBorderRadius,
              ),
            ),
          ),
          child: const Text('Save Semester'),
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No subjects added yet',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to add subjects',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  void _showAddSubjectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddSubjectDialog(),
    );
  }

  void _showSaveSemesterDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    final gpaController = Get.find<GPAController>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Save Semester'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Semester Name',
            hintText: 'e.g., Fall 2023',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          Obx(() => ElevatedButton(
            onPressed: gpaController.isLoading.value
                ? null
                : () async {
                    if (controller.text.trim().isNotEmpty) {
                      await gpaController.saveSemester(controller.text.trim());
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    } else {
                      Get.snackbar('Error', 'Please enter semester name',backgroundColor: Colors.red.shade100, colorText: Colors.black);
                    }
                  },
            child: gpaController.isLoading.value
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          )),
        ],
      ),
    );
  }
}
