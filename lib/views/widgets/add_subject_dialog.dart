import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/gpa_controller.dart';
import '../../core/constants/app_constants.dart';

class AddSubjectDialog extends StatelessWidget {
  const AddSubjectDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final gpaController = Get.find<GPAController>();

    return AlertDialog(
      title: const Text('Add Subject'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Course Name
            TextField(
              decoration: const InputDecoration(
                labelText: AppConstants.courseName,
                hintText: 'Enter course name',
              ),
              onChanged: (value) => gpaController.courseName.value = value,
            ),
            const SizedBox(height: 16),

            // Credit Hours
            Obx(() => DropdownButtonFormField<int>(
              initialValue: gpaController.creditHours.value,
              decoration: const InputDecoration(
                labelText: AppConstants.creditHours,
              ),
              items: List.generate(6, (index) => index + 1)
                  .map((hours) => DropdownMenuItem(
                        value: hours,
                        child: Text('$hours ${hours == 1 ? 'Credit' : 'Credits'}'),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  gpaController.creditHours.value = value;
                }
              },
            )),
            const SizedBox(height: 16),

            // Total Marks
            TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Total Marks',
                hintText: 'e.g., 100',
              ),
              onChanged: (value) {
                gpaController.totalMarks.value = double.tryParse(value) ?? 100.0;
              },
            ),
            const SizedBox(height: 16),

            // Obtained Marks
            TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Obtained Marks',
                hintText: 'e.g., 85',
              ),
              onChanged: (value) {
                gpaController.obtainedMarks.value = double.tryParse(value) ?? 0.0;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            gpaController.resetForm();
            Get.back();
          },
          child: const Text(AppConstants.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            gpaController.addSubject();
            Get.back();
          },
          child: const Text(AppConstants.addSubject),
        ),
      ],
    );
  }
}