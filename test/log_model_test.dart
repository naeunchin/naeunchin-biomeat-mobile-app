import 'package:flutter_test/flutter_test.dart';
import 'package:project/models/log_model.dart';

void main() {
  group('LogModel Data Serialization Tests', () {
    test('Should convert LogModel to JSON and back to LogModel accurately', () {
      // Arrange: Create a fake log locally
      final testDate = DateTime(2023, 10, 1);

      final originalLog = LogModel(timestamp: testDate, veggies: []);

      // Act: Convert the object into a JSON map, then rebuild it into a new object
      final Map<String, dynamic> jsonMap = originalLog.toJson();
      final recreatedLog = LogModel.fromJson(jsonMap);

      // Assert: Prove the data survived the transformation intact
      expect(recreatedLog.timestamp, testDate);
      // Proves the empty list survived
      expect(recreatedLog.veggies, isEmpty);
    });
  });
}
