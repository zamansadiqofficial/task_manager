import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/theme/app_text_styles.dart';
import '../../data/controllers/task_controller.dart';
import '../../data/models/task.dart';
import '../widgets/primary_button.dart';

class TaskFormView extends StatefulWidget {
  const TaskFormView({super.key});

  @override
  State<TaskFormView> createState() => _TaskFormViewState();
}

class _TaskFormViewState extends State<TaskFormView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TaskController _taskController;
  Task? _task;

  bool get _isEditing => _task != null;

  @override
  void initState() {
    super.initState();
    _taskController = Get.find<TaskController>();
    final argument = Get.arguments;
    _task = argument is Task ? argument : null;
    _titleController = TextEditingController(text: _task?.title ?? '');
    _descriptionController = TextEditingController(
      text: _task?.description ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit task' : 'Add task')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            children: [
              Text(
                _isEditing ? 'Make an update' : 'What needs to get done?',
                style: AppTextStyles.pageTitle,
              ),
              const SizedBox(height: 8),
              Text(
                _isEditing
                    ? 'Change the details of your task below.'
                    : 'Add a title and optional details for your task.',
                style: AppTextStyles.body,
              ),
              const SizedBox(height: 28),
              const Text('Task title', style: AppTextStyles.label),
              const SizedBox(height: 9),
              TextFormField(
                controller: _titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'e.g. Prepare project presentation',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a task title.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 22),
              const Text('Description (optional)', style: AppTextStyles.label),
              const SizedBox(height: 9),
              TextFormField(
                controller: _descriptionController,
                minLines: 4,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Add a few details to help you get started...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: _isEditing ? 'Save changes' : 'Create task',
                icon: _isEditing ? Icons.save_outlined : Icons.add,
                onPressed: _saveTask,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final title = _titleController.text;
    final description = _descriptionController.text;
    if (_task case final task?) {
      _taskController.updateTask(task, title: title, description: description);
    } else {
      _taskController.addTask(title: title, description: description);
    }
    Get.back();
  }
}
