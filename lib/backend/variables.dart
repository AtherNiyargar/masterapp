import 'package:flutter/foundation.dart' show ValueNotifier;

class DateRange {
  final ValueNotifier<List<Map<String, dynamic>>> range;

  final List<Map<String, dynamic>> original;

  DateRange({required List<Map<String, dynamic>> range})
    : range = ValueNotifier(range),
      original = range;
}

class Amount {
  final ValueNotifier<String> amount = ValueNotifier<String>("");
}


class StateTest {
  final ValueNotifier<int> t = ValueNotifier<int>(0);
}


  // List<Map<String, dynamic>> origina = [];



  // I really didnt get this how this is working
  // apparently, this is the constructor for final variables of a class
  // DateRange(List<Map<String, dynamic>> date) : dateRange = ValueNotifier(date);
  // DateRange({required this.range});
  // ValueNotifier<List<Map<String, dynamic>>> original;

  // ValueNotifier endDate = ValueNotifier("");
  // // DateRange(String this.startDate, String endDate);
  // updateDates(String startDate, String endDate) {
  //   this.startDate = ValueNotifier<startDate>;
  // }  }

