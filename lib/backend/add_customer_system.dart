import 'package:masterapp/main.dart' show supabaseClient;

Future addCustomerInDB(String name, String phone) async {
  await supabaseClient.from("accounts").insert({"name": name, "phone": phone});
}