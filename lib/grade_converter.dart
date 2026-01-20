/// Support for doing something awesome.
///
/// More dartdocs go here.
class GradeConverter {

  static String toLetter(int numericGrade) {

    if (numericGrade < 0 || numericGrade > 100) {
      throw ArgumentError('Grade must be between 0 and 100.');
    }

    if (numericGrade >= 90) {
      print('A');
      return 'A';

    } else if (numericGrade >= 80) {
      print('B');
      return 'B';

    } else if (numericGrade >= 70) {
      print('C');
      return 'C';

    } else if (numericGrade >= 60) {
      print('D');
      return 'D';

    } else {
      print('F');
      return 'F';
    }

  }

}