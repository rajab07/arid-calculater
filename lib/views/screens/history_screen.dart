import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cgpa_controller.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/semester.dart' as model;

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ✅ ADD THIS LINE (fix)
    Get.put(CGPAController(Get.find()));

    final cgpaController = Get.find<CGPAController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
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
            // Summary
            Container(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              color: Theme.of(
                context,
              ).primaryColor.withAlpha((0.1 * 255).round()),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSummaryCard(
                    'Total Semesters',
                    cgpaController.semesters.length.toString(),
                    Colors.blue,
                  ),
                  _buildSummaryCard(
                    'Overall CGPA',
                    cgpaController.cgpa.value.toStringAsFixed(2),
                    Colors.green,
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

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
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
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('GPA: ${semester.gpa.toStringAsFixed(2)}'),
            Text('Credits: ${semester.totalCreditHours}'),
            Text(
              'Date: ${semester.createdAt.toString().split(' ')[0]}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () =>
              _showDeleteDialog(context, semester.id!, semester.name),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No history available',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Saved semesters will appear here',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int id, String name) {
    final cgpaController = Get.find<CGPAController>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Semester'),
        content: Text('Are you sure you want to delete "$name"?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              cgpaController.deleteSemester(id);
              Get.back();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}