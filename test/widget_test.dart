import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab6/main.dart';

void main() {
  testWidgets('Lab 6 menu renders all chapter 6 modules', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CHAPTER 06'), findsOneWidget);
    for (final title in [
      'ActivityForm',
      'ControllerExample',
      'StudentRegisterForm',
      'RadioGroup & RadioListTile',
      'AddActivityForm',
      'DateWidget',
    ]) {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(title), findsOneWidget);
    }
  });
}
