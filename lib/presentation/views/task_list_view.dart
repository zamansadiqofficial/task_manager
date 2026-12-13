import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../data/controllers/task_controller.dart';
import '../../data/models/task.dart';
import '../widgets/empty_tasks_view.dart';
import '../widgets/task_card.dart';
import '../widgets/task_filter_bar.dart';

class TaskListView extends StatelessWidget {
  const TaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFEEF0FF),
              child: Icon(Icons.person_outline, color: AppColors.primary),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            const Text('Make today count', style: AppTextStyles.pageTitle),
            const SizedBox(height: 6),
            const Text(
              'A little progress adds up. Keep going!',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 22),
            _TaskSummary(controller: controller),
            const SizedBox(height: 28),
            Row(
              children: [
                const Expanded(
                  child: Text('Your tasks', style: AppTextStyles.sectionTitle),
                ),
                TextButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.taskForm),
                  icon: const Icon(Icons.add, size: 19),
                  label: const Text('Add task'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TaskFilterBar(controller: controller),
            const SizedBox(height: 14),
            Obx(() {
              final tasks = controller.visibleTasks;
              if (tasks.isEmpty) {
                return EmptyTasksView(
                  filtered: controller.tasks.isNotEmpty,
                  onAddTask: () => Get.toNamed(AppRoutes.taskForm),
                );
              }
              return Column(
                children: tasks
                    .map(
                      (task) => TaskCard(
                        key: ValueKey(task.id),
                        task: task,
                        onToggle: () => controller.toggleCompletion(task),
                        onEdit: () => _editTask(task),
                        onDelete: () => _confirmDelete(task, controller),
                      ),
                    )
                    .toList(),
              );
            }),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(AppRoutes.taskForm),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New task'),
      ),
    );
  }

  void _editTask(Task task) {
    Get.toNamed(AppRoutes.taskForm, arguments: task);
  }

  Future<void> _confirmDelete(Task task, TaskController controller) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete task?'),
        content: Text('“${task.title}” will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
      barrierDismissible: false,
    );
    if (confirmed == true) {
      controller.deleteTask(task);
    }
  }
}

class _TaskSummary extends StatelessWidget {
  const _TaskSummary({required this.controller});

  final TaskController controller;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaskController>(
      builder: (controller) => Row(
        children: [
          Expanded(
            child: _SummaryValue(
              value: '${controller.totalCount}',
              label: 'Total tasks',
            ),
          ),
          _summaryDivider(),
          Expanded(
            child: _SummaryValue(
              value: '${controller.activeCount}',
              label: 'In progress',
            ),
          ),
          _summaryDivider(),
          Expanded(
            child: _SummaryValue(
              value: '${controller.completedCount}',
              label: 'Completed',
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryDivider() {
    return Container(
      width: 1,
      height: 38,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withValues(alpha: 0.3),
    );
  }
}

class _SummaryValue extends StatelessWidget {
  const _SummaryValue({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
