import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Create PNG asset for butterfly', () {
    final dir = Directory('assets/images');
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }

    const base64Png =
        'iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAC9SURBVHgB7VTBDoAgCGvO/39qD9vDFm2Bth324C3R1LzX4AAB/4i9N9aOInKxM4z3vXee7y3W/j3X4xIR33fOfU93X3m+I2B+BMB/BAAnkQNAAigxQA2gwgAtwK0G2ICxAt4FfAjYAnwKmAB0Ac8CVAC9AH3/X4A4AygCqAGmC9gCJAJoAWYA/wCUAZIBxADKAOIBwgDCALMAqAE0AbMAugA3ATcAnwJmAI4AjwJUAJIBuQFMAeIArgBOAg+y8wN5xT+mFADjEwAAAABJRU5ErkJggg==';

    final bytes = base64Decode(base64Png);
    final file = File('assets/images/butterfly.png');
    file.writeAsBytesSync(bytes);
    expect(file.existsSync(), isTrue);
  });
}
