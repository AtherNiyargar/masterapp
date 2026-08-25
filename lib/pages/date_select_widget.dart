import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
import 'package:masterapp/backend/days_calculator.dart'
    show daysCalculate, sortList;
import 'package:masterapp/backend/variables.dart';

class DateSelectWidget extends StatelessWidget {
  final List<Map<String, dynamic>> allData;
  final DateRange dateRange;
  final Amount amount;
  const DateSelectWidget({
    super.key,
    required this.allData,
    required this.dateRange,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: compute(daysCalculate, [
        allData.last["created_at"],
        allData.first["created_at"],
        amount,
      ]),
      builder: (context, snapshot) {
        if (snapshot.connectionState == .done) {
          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final data = snapshot.data;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: DropdownMenu(
                textAlign: .center,
                width: 1000,
                leadingIcon: const Icon(Icons.calendar_month_rounded),
                initialSelection: data!.first.value,
                dropdownMenuEntries: data,
                onSelected: (value) {
                  if (value[0] == "All dates") {
                    dateRange.range.value = allData;
                    amount.amount.value = "";
                  } else {
                    dateRange.range.value = sortList(
                      value[0],
                      value[1],
                      allData,
                      amount
                    );
                  }
                },
              ),
            );
          }
          return const Text("No Data");
        }
        return const CircularProgressIndicator();
      },
    );
  }
}
