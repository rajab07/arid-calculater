import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/university_controller.dart';
import '../../core/constants/app_constants.dart';

class UniversitySelectionScreen extends StatelessWidget {
  const UniversitySelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UniversityController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select University'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Text(
                'Choose your university to continue',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Your selected university will determine the home screen context.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search universities...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: Obx(
                    () => controller.searchQuery.value.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () => controller.clearSearch(),
                          )
                        : const SizedBox.shrink(),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.cardBorderRadius,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onChanged: (value) => controller.updateSearch(value),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Obx(() {
                  final filtered = controller.filteredUniversities;
                  if (filtered.isEmpty) {
                    return Center(
                      child: Text(
                        'No universities found',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final university = filtered[index];
                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppConstants.cardBorderRadius,
                          ),
                        ),
                        child: ListTile(
                          title: Text(university),
                          subtitle: const Text('Tap to use this university'),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            controller.selectUniversity(university);
                            Get.offAllNamed(AppConstants.homeRoute);
                          },
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
