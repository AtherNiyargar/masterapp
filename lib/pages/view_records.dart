// import 'package:flutter/foundation.dart';
// import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
// import 'package:masterapp/backend/days_calculator.dart';
import 'package:masterapp/backend/variables.dart';
import 'package:masterapp/main.dart' show supabaseClient;
import 'package:masterapp/pages/date_select_widget.dart';
// import 'package:masterapp/backend/days_calculator.dart';
// import 'package:masterapp/backend/delete_record.dart';
// import 'package:masterapp/main.dart' show supabaseClient;
// import 'package:masterapp/pages/date_select_widget.dart';
import 'package:masterapp/pages/view_record_sub_page.dart';

// void _calculateAmount(List<Map<String, dynamic>> data, Amount amount) async {
// await compute(calculateAmount, [data, amount]);
// }
final ValueNotifier<int> appRebuildNotifier = ValueNotifier<int>(0);

class ViewRecords extends StatelessWidget {
  final Map customerDetail;
  const ViewRecords({super.key, required this.customerDetail});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: appRebuildNotifier,
      builder: (_, _, _) {
        return Scaffold(
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async {
              await Navigator.pushNamed(
                context,
                "/AddRecord",
                arguments: customerDetail,
              );
            },
            label: const Text("नई एंट्री जोड़े", style: TextStyle(fontSize: 18)),
            icon: const Icon(Icons.add_rounded),
          ),
          appBar: AppBar(
            title: ListTile(
              title: Text(customerDetail["name"]),
              subtitle: Text("+91 ${customerDetail["phone"]}"),
            ),
            // centerTitle: true,
          ),
          body: FutureBuilder(
            future: supabaseClient
                .from("records")
                .select("*")
                .eq("phone", customerDetail["phone"])
                .order("created_at", ascending: false),
            builder: (context, snapshot) {
              if (snapshot.connectionState == .done) {
                if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  final data = snapshot.data!;
                  DateRange dateRange = DateRange(range: data);
                  Amount amount = Amount();
                  // _calculateAmount(data, amount);
                  return Column(
                    children: [
                      DateSelectWidget(
                        allData: data,
                        dateRange: dateRange,
                        amount: amount,
                      ),
                      ValueListenableBuilder(
                        valueListenable: amount.amount,
                        builder: (context, value, _) {
                          return Text(value);
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: dateRange.range,
                        builder: (context, value, _) {
                          return ViewRecordSubPage(customerDetail: value);
                        },
                      ),
                    ],
                  );
                  // menuEntries = daysCalculate(
                  //   data!.last["created_at"],
                  //   data.first["created_at"],
                  // );
                }
                return const Center(
                  child: Text(
                    "कोई रिकॉर्ड नहीं मिला",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
          // body: ViewRecordSubPage(customerDetail: widget.customerDetail),
        );
      },
    );
  }
}

// import 'package:collection/collection.dart';
// import 'package:flutter/material.dart';

// /// Flutter code sample for [DropdownMenu].

// const List<String> list = <String>['One', 'Two', 'Three', 'Four'];

// void main() => runApp(const DropdownMenuApp());

// class DropdownMenuApp extends StatelessWidget {
//   const DropdownMenuApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('DropdownMenu Sample')),
//         body: const Center(child: DropdownMenuExample()),
//       ),
//     );
//   }
// }

// class DropdownMenuExample extends StatefulWidget {
//   const DropdownMenuExample({super.key});

//   @override
//   State<DropdownMenuExample> createState() => _DropdownMenuExampleState();
// }

// typedef MenuEntry = DropdownMenuEntry<String>;

// class _DropdownMenuExampleState extends State<DropdownMenuExample> {
//   static final List<MenuEntry> menuEntries = UnmodifiableListView<MenuEntry>(
//     list.map<MenuEntry>((String name) => MenuEntry(value: name, label: name)),
//   );
//   String dropdownValue = list.first;

//   @override
//   Widget build(BuildContext context) {
//     return DropdownMenu<String>(
//       initialSelection: list.first,
//       onSelected: (String? value) {
//         // This is called when the user selects an item.
//         setState(() {
//           dropdownValue = value!;
//         });
//       },
//       dropdownMenuEntries: menuEntries,
//     );
//   }
// }
