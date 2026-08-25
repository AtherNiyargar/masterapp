import 'package:flutter/material.dart';
import 'package:masterapp/backend/delete_record.dart' show deleteRecord;
import 'package:masterapp/pages/view_records.dart' show appRebuildNotifier;

class ViewRecordSubPage extends StatefulWidget {
  final List<Map<String, dynamic>> customerDetail;
  const ViewRecordSubPage({super.key, required this.customerDetail});

  @override
  State<ViewRecordSubPage> createState() => _ViewRecordSubPageState();
}

class _ViewRecordSubPageState extends State<ViewRecordSubPage> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 120, top: 16),

              itemCount: widget.customerDetail.length,
              itemBuilder: (context, index) {
                final dateTime = widget.customerDetail[index]["created_at"]
                    .split("T");
                final date = dateTime[0];
                var hr = int.parse(dateTime[1].substring(0, 2));
                final amPm = hr >= 12 ? "PM" : "AM";
                hr = hr > 12 ? hr - 12 : hr;
                final time = "$hr${dateTime[1].substring(2, 8)} $amPm";

                return Card(
                  child: ExpansionTile(
                    title: Text(date, style: TextStyle(fontSize: 18)),
                    subtitle: Text(time, style: TextStyle(fontSize: 14)),
                    children: [
                      SizedBox(
                        child: Container(
                          alignment: .center,
                          child: Row(
                            crossAxisAlignment: .center,
                            mainAxisAlignment: .center,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    const Text("वज़न"),
                                    Text(
                                      widget.customerDetail[index]['weight'],
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    const Text("फेट"),
                                    Text(widget.customerDetail[index]['fat']),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    const Text("राशि"),
                                    Text(
                                      widget.customerDetail[index]["amount"],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
