import 'package:get/get.dart';

import '../../presentation/views/task_form_view.dart';
import '../../presentation/views/task_list_view.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static final pages = <GetPage>[
    GetPage(name: AppRoutes.tasks, page: TaskListView.new),
    GetPage(name: AppRoutes.taskForm, page: TaskFormView.new),
  ];
}
