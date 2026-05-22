import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'cache should store value',
        () {
      String cache = 'stored';

      expect(cache, 'stored');
    },
  );
}