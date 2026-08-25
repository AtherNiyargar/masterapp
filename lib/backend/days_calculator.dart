import 'package:flutter/material.dart' show DropdownMenuEntry;
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:masterapp/backend/variables.dart' show Amount;

List<DropdownMenuEntry> daysCalculate(List l) {
  String firstDate = l[0];
  String lastDate = l[1];

  final List<Map<String, String>> result = [];
  var fDate = DateTime.parse(firstDate.substring(0, 10));
  final deadLine = DateTime.parse(lastDate);
  DateTime lDate;
  DateFormat formatter = DateFormat("dd MMM yyyy");

  for (var n = 0; deadLine.isAfter(fDate); n++) {
    if (n == 0) {
      final range = fDate.day;
      if (range <= 10) {
        fDate = fDate.add(Duration(days: -range + 1));
      } else if (range <= 20) {
        fDate = fDate.add(Duration(days: -(range % 11)));
      } else if (range <= 31) {
        fDate = fDate.add(Duration(days: -(range % 21)));
      }
      lDate = fDate.add(Duration(days: 10)).day == 31
          ? fDate.add(Duration(days: 10))
          : fDate.add(Duration(days: 9));
      result.add({
        "name": "${formatter.format(fDate)}  ---  ${formatter.format(lDate)}",
        "fdate": fDate.toString(),
        "ldate": lDate.toString(),
      });
      fDate = lDate.add(Duration(days: 1));
      continue;
    }
    if (fDate.day > fDate.add(Duration(days: 10)).day) {
      final deduct = 10 - fDate.add(Duration(days: 10)).day;
      lDate = fDate.add(Duration(days: deduct));
    } else {
      lDate = fDate.add(Duration(days: 10)).day == 31
          ? fDate.add(Duration(days: 10))
          : fDate.add(Duration(days: 9));
    }
    result.add({
      "name": "${formatter.format(fDate)}  ---  ${formatter.format(lDate)}",
      "fdate": fDate.toString(),
      "ldate": lDate.toString(),
    });
    fDate = lDate.add(Duration(days: 1));
  }

  var entries = result.map((e) {
    return DropdownMenuEntry(
      label: e["name"]!,
      value: [e["fdate"], e["ldate"]],
    );
  }).toList();
  entries = entries.reversed.toList();
  entries.insert(
    0,
    DropdownMenuEntry(label: "All dates", value: ["All dates"]),
  );
  return entries;
}

List<Map<String, dynamic>> sortList(
  final String startDate,
  final String endDate,
  final List<Map<String, dynamic>> mainList,
  Amount amount,
) {
  double tempAmount = 0;
  final List<Map<String, dynamic>> result = [];
  final fdate = DateTime.parse(startDate);
  final ldate = DateTime.parse(endDate).add(Duration(days: 1));
  for (var date in mainList) {
    if (DateTime.parse(date["created_at"]).isAfter(fdate) &&
        DateTime.parse(date["created_at"]).isBefore(ldate)) {
      result.add(date);
      tempAmount += double.parse(date["amount"]);
    }
  }

  amount.amount.value =
      "कुल राशि = ${NumberFormat.decimalPattern("en_IN").format(tempAmount)}";
  return result;
}
