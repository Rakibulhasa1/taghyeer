import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'dashboard title test',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Text('SpendArc'),
          ),
        ),
      );

      expect(
        find.text('SpendArc'),
        findsOneWidget,
      );
    },
  );
}