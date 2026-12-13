# Task Manager

A Flutter task manager built with GetX. It provides a task list with completion
status and filters, plus forms to add and edit tasks. Deleting a task requires
confirmation.

## Features

- View tasks with their title, optional description, and completion status.
- Filter the list to show all, active, or completed tasks.
- Add a task with a required title and optional description.
- Edit task details and toggle completion from the list.
- Delete a task after confirming the action.
- See a summary of total, active, and completed tasks.

The app starts with two sample tasks so the list and both completion states are
visible on first launch. Tasks are currently held in memory; they are reset
when the app restarts.

## Architecture

The project separates app setup, task data and actions, and the presentation
layer. This keeps widgets focused on display and user input, while the
controller owns task state and operations.

```text
lib/
  main.dart
  app/
    bindings/
      task_binding.dart
    routes/
      app_pages.dart
      app_routes.dart
    theme/
      app_colors.dart
      app_text_styles.dart
      app_theme.dart
  data/
    controllers/
      task_controller.dart
    models/
      task.dart
  presentation/
    views/
      task_list_view.dart
      task_form_view.dart
    widgets/
      empty_tasks_view.dart
      primary_button.dart
      task_card.dart
      task_filter_bar.dart
```

### App setup and routing

- **`main.dart`** starts the app as a `GetMaterialApp`. GetX's app widget is
  used for named navigation, dependency lookup, and dialogs.
- **Routes (`app/routes/`)** define route names separately from the page table.
  `AppPages` maps the task-list and task-form routes to their views, avoiding
  navigation paths being scattered through the UI.
- **`TaskBinding`** lazily registers `TaskController`. Views retrieve the shared
  controller with `Get.find<TaskController>()`, so the UI and task actions use
  the same state.

### Task data and state

- **`Task` (`data/models/task.dart`)** represents one task and provides
  `copyWith` for creating an updated task while retaining its ID and other
  unchanged values.
- **`TaskController` (`data/controllers/task_controller.dart`)** owns the
  `RxList<Task>`, the selected filter, summary counts, and add, edit, toggle,
  and delete operations. Keeping these actions in one controller prevents
  presentation widgets from owning or duplicating business logic.
- **`Obx`** is used for the task list and filter selection. These areas rebuild
  in response to the observable task and filter state.
- **`GetBuilder`** is used for the task summary. Controller actions explicitly
  call `update()` after changing tasks, so this compact summary only rebuilds
  when the controller signals an update.

### Presentation and styling

- **`TaskListView`** displays the summary, filters, task cards, and empty state.
  It asks for confirmation before calling the controller to delete a task.
- **`TaskFormView`** handles both creation and editing. It validates that the
  title is not blank and uses the same controller actions in either mode.
- **Reusable widgets** (`TaskCard`, `TaskFilterBar`, `EmptyTasksView`, and
  `PrimaryButton`) keep repeated UI and interaction patterns consistent and
  easier to maintain.
- **Theme files (`app/theme/`)** separate the color palette, reusable text
  styles, and Material theme configuration from screen layouts. This makes
  visual changes consistent across the app.

## Requirements

- Flutter SDK compatible with the constraint in `pubspec.yaml`
- Dart SDK compatible with the constraint in `pubspec.yaml`

GetX is the app's dependency for state management, dependency injection,
routing, and dialogs. Flutter's Material widgets provide the interface.

## Run the app

```sh
flutter pub get
flutter run
```

## Verify the app

```sh
flutter analyze
flutter test
```

The widget tests cover filtering, delete confirmation, and the create/edit/
confirmed-delete flow.
# task_manager
