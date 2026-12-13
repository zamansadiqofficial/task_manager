import 'package:get/get.dart';

import '../../data/controllers/task_controller.dart';

class TaskBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskController>(TaskController.new, fenix: true);
  }
}
