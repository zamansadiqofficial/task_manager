import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:task_manager/data/controllers/task_controller.dart';
import 'package:task_manager/main.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('filters tasks by completion state', (tester) async {
    await tester.pumpWidget(const TaskManagerApp());
    await tester.pumpAndSettle();

    expect(find.text('Plan my week'), findsOneWidget);
    expect(find.text('Review project notes'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Completed'));
    await tester.pumpAndSettle();

    expect(find.text('Review project notes'), findsOneWidget);
    expect(find.text('Plan my week'), findsNothing);
  });

  testWidgets('asks before deleting a task', (tester) async {
    await tester.pumpWidget(const TaskManagerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Task actions').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();

    expect(find.text('Delete task?'), findsOneWidget);
    expect(
      find.text('“Plan my week” will be permanently removed.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('Plan my week'), findsOneWidget);
    expect(Get.find<TaskController>().tasks, hasLength(2));
  });

  testWidgets('creates, edits, and deletes a task', (tester) async {
    await tester.pumpWidget(const TaskManagerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('New task'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).first,
      'Ship the feature',
    );
    await tester.enterText(
      find.byType(TextFormField).last,
      'Prepare the release notes.',
    );
    await tester.tap(find.text('Create task'));
    await tester.pumpAndSettle();

    expect(find.text('Ship the feature'), findsOneWidget);

    await tester.tap(find.byTooltip('Task actions').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).first,
      'Ship the updated feature',
    );
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(find.text('Ship the updated feature'), findsOneWidget);
    expect(find.text('Ship the feature'), findsNothing);

    await tester.tap(find.byTooltip('Task actions').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Ship the updated feature'), findsNothing);
  });
}
