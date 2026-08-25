import 'package:flutter/material.dart';
import 'package:masterapp/backend/variables.dart' show Amount, DateRange;
import 'package:masterapp/main.dart' show supabaseClient;
import 'package:masterapp/pages/date_select_widget.dart';

// void calculateAmount(List<Map<String, dynamic>> data, Amount amount) {
//   double total = 0;
//   for (Map i in data) {
//     total += double.parse(i["amount"]);
//   }
//   amount.amount.value = total;
// }

class ConsumerPage extends StatefulWidget {
  const ConsumerPage({super.key});

  @override
  State<ConsumerPage> createState() => _ConsumerPageState();
}

class _ConsumerPageState extends State<ConsumerPage> {
  late final String? phone;
  late final Amount amount;

  @override
  void initState() {
    super.initState();
    phone = supabaseClient.auth.currentUser!.phone;
    amount = Amount();
  }

  @override
  void dispose() {
    amount.amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // amount.amount.value = 0;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Records"),
        centerTitle: true,
        actions: [
          PopupMenuButton(
            tooltip: "Know the developer",
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Row(
                    children: [
                      const Icon(Icons.logout_rounded),
                      const SizedBox(width: 8),
                      const Text("Logout"),
                    ],
                  ),
                  onTap: () async {
                    await supabaseClient.auth.signOut();
                    if (!context.mounted) return;
                    Navigator.of(context).popAndPushNamed("/");
                  },
                ),
                PopupMenuItem(
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline_rounded),
                      SizedBox(width: 8),
                      Text("About App"),
                    ],
                  ),
                  onTap: () => Navigator.of(context).pushNamed("/AboutPage"),
                ),
              ];
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: supabaseClient
                  .from("records")
                  .select("*")
                  .eq("phone", phone!)
                  .order("created_at", ascending: false),
              builder: (context, snapshot) {
                if (snapshot.connectionState == .done) {
                  if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    var data = snapshot.data!;
                    // WidgetsBinding.instance.addPostFrameCallback((_) {
                    //   calculateAmount(data, amount);
                    DateRange dateRange = DateRange(range: data);
                    // });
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
                        Expanded(
                          child: ValueListenableBuilder(
                            valueListenable: dateRange.range,
                            builder: (context, value, _) {
                              data = value;
                              return ListView.builder(
                                itemCount: data.length,
                                itemBuilder: (context, index) {
                                  final dateTime = data[index]["created_at"].split(
                                    "T",
                                  );
                                  final date = dateTime[0];
                                  final time = dateTime[1].toString().substring(
                                    0,
                                    8,
                                  );
                              
                                  return Card(
                                    child: ExpansionTile(
                                      title: Text(date),
                                      subtitle: Text(time),
                                      children: [
                                        Container(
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
                                                      data[index]['weight']
                                                          .toString(),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    const Text("फेट"),
                                                    Text(
                                                      data[index]['fat'].toString(),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    const Text("राशि"),
                                                    Text(
                                                      data[index]["amount"]
                                                          .toString(),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            }
                          ),
                        ),
                      ],
                    );
                  } else {
                    return const Center(child: Text("कोई रिकॉर्ड नहीं मिला"));
                  }
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
