import 'package:test/test.dart';
import 'package:grade_converter/grade_converter.dart';

void main() {
  group('GradeConverter', () {
    test('returns A for grades 90–100', () {
      expect(GradeConverter.toLetter(90), 'A');
      expect(GradeConverter.toLetter(100), 'A');
    });

    test('returns B for grades 80–89', () {
      expect(GradeConverter.toLetter(80), 'B');
      expect(GradeConverter.toLetter(89), 'B');
    });

    test('returns C for grades 70–79', () {
      expect(GradeConverter.toLetter(70), 'C');
      expect(GradeConverter.toLetter(79), 'C');
    });

    test('returns D for grades 60–69', () {
      expect(GradeConverter.toLetter(60), 'D');
      expect(GradeConverter.toLetter(69), 'D');
    });

    test('returns F for grades below 60', () {
      expect(GradeConverter.toLetter(59), 'F');
      expect(GradeConverter.toLetter(0), 'F');
    });

    test('throws ArgumentError for invalid inputs', () {
      expect(() => GradeConverter.toLetter(-5), throwsArgumentError);
      expect(() => GradeConverter.toLetter(150), throwsArgumentError);
    });
  });
}