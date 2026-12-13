import 'package:get/get.dart';

import '../models/task.dart';

enum TaskFilter { all, active, completed }

class TaskController extends GetxController {
  final RxList<Task> tasks = <Task>[
    const Task(
      id: 'welcome-1',
      title: 'Plan my week',
      description: 'List the priorities for the days ahead.',
    ),
    const Task(
      id: 'welcome-2',
      title: 'Review project notes',
      description: 'Capture any follow-up items.',
      isCompleted: true,
    ),
  ].obs;

  final Rx<TaskFilter> selectedFilter = TaskFilter.all.obs;

  int get totalCount => tasks.length;
  int get completedCount => tasks.where((task) => task.isCompleted).length;
  int get activeCount => totalCount - completedCount;

  List<Task> get visibleTasks {
    switch (selectedFilter.value) {
      case TaskFilter.all:
        return tasks.toList();
      case TaskFilter.active:
        return tasks.where((task) => !task.isCompleted).toList();
      case TaskFilter.completed:
        return tasks.where((task) => task.isCompleted).toList();
    }
  }

  void setFilter(TaskFilter filter) {
    selectedFilter.value = filter;
  }

  void addTask({required String title, required String description}) {
    tasks.insert(
      0,
      Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        description: description.trim(),
      ),
    );
    update();
  }

  void updateTask(
    Task task, {
    required String title,
    required String description,
  }) {
    final index = tasks.indexWhere((item) => item.id == task.id);
    if (index == -1) {
      return;
    }
    tasks[index] = task.copyWith(
      title: title.trim(),
      description: description.trim(),
    );
    update();
  }

  void toggleCompletion(Task task) {
    final index = tasks.indexWhere((item) => item.id == task.id);
    if (index == -1) {
      return;
    }
    tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    update();
  }

  void deleteTask(Task task) {
    tasks.removeWhere((item) => item.id == task.id);
    update();
  }
}
