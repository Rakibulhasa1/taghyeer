import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'transaction delete test',
        () {
      final items = [1, 2, 3];

      items.remove(2);

      expect(items.contains(2), false);
    },
  );
}