import 'package:my_notes/constatnts.dart';

class MyDate {
  static String getDate() {
    return '${DateTime.now().day} ${kMonthNames[DateTime.now().month - 1]} ${DateTime.now().year}';
  }
}
