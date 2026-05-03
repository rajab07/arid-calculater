import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cgpa_controller.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/semester.dart' as model;

class CGPAScreen extends StatelessWidget {
  const CGPAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CGPAController(Get.find()));
    final cgpaController = Get.find<CGPAController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('CGPA Calculator'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => cgpaController.refreshData(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        if (cgpaController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          children: [
            // CGPA Display
            Container(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              color: Theme.of(
                context,
              ).primaryColor.withAlpha((0.1 * 255).round()),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildResultCard(
                        'CGPA',
                        cgpaController.cgpa.value.toStringAsFixed(2),
                        Colors.blue,
                      ),
                      _buildResultCard(
                        'Percentage',
                        '${cgpaController.percentage.value.toStringAsFixed(2)}%',
                        Colors.green,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildResultCard(
                    'Total Credit Hours',
                    cgpaController.totalCreditHours.value.toString(),
                    Colors.orange,
                    isFullWidth: true,
                  ),
                ],
              ),
            ),

            // Semesters List
            Expanded(
              child: cgpaController.semesters.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(
                        AppConstants.defaultPadding,
                      ),
                      itemCount: cgpaController.semesters.length,
                      itemBuilder: (context, index) {
                        final semester = cgpaController.semesters[index];
                        return _buildSemesterCard(context, semester);
                      },
                    ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildResultCard(
    String title,
    String value,
    Color color, {
    bool isFullWidth = false,
  }) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: Card(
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
      ),
    );
  }

  Widget _buildSemesterCard(BuildContext context, model.Semester semester) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      child: ListTile(
        title: Text(
          semester.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'GPA: ${semester.gpa.toStringAsFixed(2)} • Credits: ${semester.totalCreditHours}',
        ),
        trailing: Text(
          semester.createdAt.toString().split(' ')[0], // Date only
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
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
            'No semesters saved yet',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Calculate and save semesters to see CGPA',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
