
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'list should not be empty',
        () {
      final data = [1, 2, 3];

      expect(data.isNotEmpty, true);
    },
  );
}










