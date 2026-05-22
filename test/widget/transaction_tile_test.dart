import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'transaction tile render test',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: ListTile(
              title: Text('Salary'),
            ),
          ),
        ),
      );

      expect(
        find.text('Salary'),
        findsOneWidget,
      );
    },
  );
}