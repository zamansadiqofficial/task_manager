import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/bindings/task_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: TaskBinding(),
      initialRoute: AppRoutes.tasks,
      getPages: AppPages.pages,
    );
  }
}
