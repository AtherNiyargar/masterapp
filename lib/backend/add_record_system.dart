import "package:masterapp/main.dart" show supabaseClient;

Future addRecord(final Map details) async {
  await supabaseClient.from("records").insert(details);
}
