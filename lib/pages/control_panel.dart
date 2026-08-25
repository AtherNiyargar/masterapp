import 'package:flutter/material.dart';
import 'package:masterapp/main.dart' show supabaseClient;
import 'package:masterapp/pages/view_records.dart';

class ControlPanel extends StatefulWidget {
  const ControlPanel({super.key});

  @override
  State<ControlPanel> createState() => _ControlPanelState();
}

class _ControlPanelState extends State<ControlPanel> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).pushNamed("/AddCustomer").then((value) {
            if (value == true) {
              setState(() {});
            }
          });
        },
        label: const Text("ग्राहक जोड़े", style: TextStyle(fontSize: 18)),
        icon: const Icon(Icons.add_rounded),
      ),
      appBar: AppBar(
        title: const Text("Control Panel"),
        actions: [
          PopupMenuButton(
            tooltip: "Know the developer",
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: const Row(
                    children: [
                      Icon(Icons.refresh_rounded),
                      SizedBox(width: 8),
                      Text("Refresh"),
                    ],
                  ),
                  onTap: () {
                    setState(() {});
                  },
                ),
                PopupMenuItem(
                  child: const Row(
                    children: [
                      Icon(Icons.logout_rounded),
                      SizedBox(width: 8),
                      Text("Logout"),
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
      body: FutureBuilder(
        future: supabaseClient.from('accounts').select("name, phone"),
        builder: (context, snapshot) {
          if (snapshot.connectionState == .done) {
            if (snapshot.hasData && snapshot.data!.isNotEmpty) {
              final data = snapshot.data!;
              return Column(
                spacing: 8,
                children: [
                  SearchAnchor(
                    
                    builder: (context, controller) {

                      return IconButton.filled(

                        onPressed: () => controller.openView(),

                        icon: const Icon(Icons.search_rounded),
                      );
                    },
                    suggestionsBuilder: (context, controller) {

                      final searchResult = data;
                      if (controller.text.isEmpty) {
                        return [];
                      } else {
                        final options = searchResult.where((element) {

                          return element["name"]
                              .toString()
                              .toLowerCase()
                              .contains(controller.text.toLowerCase());
                        }).toList();
                        return List.generate(options.length, (index) {
                          return ListTile(
                            title: Text(options[index]["name"]),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ViewRecords(customerDetail: options[index]),
                                ),
                                // '/ViewRecords',
                                // arguments: data[index],
                              );
                              // Navigator.pushNamed(
                              //   context,
                              //   '/ViewRecords',
                              //   arguments: options[index],
                              // );
                            },
                          );
                        });
                      }
                    },
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            titleAlignment: .center,
                            trailing: const Icon(
                              Icons.arrow_forward_ios_rounded,
                            ),
                            title: Text(
                              data[index]["name"],
                              style: TextStyle(fontSize: 18),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ViewRecords(customerDetail: data[index]),
                                ),
                                // '/ViewRecords',
                                // arguments: data[index],
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            } else {
              return const Center(child: Text("No data found"));
            }
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
