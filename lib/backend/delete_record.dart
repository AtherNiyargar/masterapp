import 'package:masterapp/main.dart' show supabaseClient;

Future deleteRecord(String createdAt) async {
  await supabaseClient.from("records").delete().eq("created_at", createdAt);
}
